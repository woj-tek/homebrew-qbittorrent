cask "qbittorrent" do
    on_ventura :or_newer do
        version "5.3.0"
        sha256 "3468e5865c26a5ca1f2d96154b06f33ba37c7751036d66ab22245fb72e903859"

        livecheck do
            url :url
            regex(/^qbittorrent[._-]v?(\d+(?:\.\d+)+)\.dmg$/i)
            strategy :github_releases do |json, regex|
                json.map do |release|
                    next if release["draft"] || release["prerelease"]

                    release["assets"]&.map do |asset|
                        match = asset["name"]&.match(regex)
                        next if match.blank?

                        match[1]
                    end
                end
            end
        end
    end

    # Renamed for consistency: app name is different in the Finder and in a shell.
    app "qbittorrent.app", target: "qBittorrent.app"

    url "https://github.com/woj-tek/homebrew-qbittorrent/releases/download/#{version}/qbittorrent-#{version}.dmg"
    name "qBittorrent"
    desc "Peer to peer Bitorrent client"
    homepage "https://www.qbittorrent.org/"

    depends_on macos: :monterey

    conflicts_with cask: [
        "c0re100-qbittorrent",
        "qbittorrent@lt20",
        "qbittorrent@lt12",
    ]

    zap trash: [
        "~/.config/qBittorrent",
        "~/Library/Application Support/qBittorrent",
        "~/Library/Caches/qBittorrent",
        "~/Library/Preferences/org.qbittorrent.qBittorrent.plist",
        "~/Library/Preferences/qBittorrent",
        "~/Library/Saved Application State/org.qbittorrent.qBittorrent.savedState",
    ]
end
