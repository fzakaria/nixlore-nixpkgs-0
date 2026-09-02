From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Vendored Chromium/Electron versions
Date: Wed, 02 Sep 2026 18:16:20 +0000
Message-ID: <559231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559231
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue shall track the versions of Electron and CEF that are vendored into Nixpkgs. We want to ensure that the ones with EOL versions are marked as insecure. Notably this tracker cannot track packages that are marked as `unfree`. 

Current EOL schedules show that these are the current oldest supported versions:

Electron: https://endoflife.date/electron (v42 as of 2026-09-02)
Chromium: https://chromiumembedded.github.io/cef/branches_and_building.html#current-release-branches-supported (v144, v150, v151, and v152 as of 2026-09-02)

These do not necessarily need to be removed from Nixpkgs, they just need to be monitored to ensure they are kept up-to-date, or that they are using properly secured downstream forks. 

* CEF = Chromium embedded framework
* Electron = Electron
* Unknown = Has Chromium files, but unable to detect what it is. Most likely case is that the package was devendored to use Nixpkg's CEF/Electron, but old vestigial files were left behind in the process.

The below search is not exhaustive, primarily due to FHS sandbox wrappers.

Packages assumed good:
* qtwebengine
* electron*
* cef-binary

# Vendored Electron/Chromium Packages
|         attribute         |         Version         |Electron/CEF|CEF/Electron Version |
|---------------------------|-------------------------|------------|---------------------|
|vscodium.out               |1.143.17183              |Electron    |Electron 43.7.7      |
|vacuum-tube.out            |2.0.1                    |Electron    |Electron 43.8.3      |
|trilium-desktop.out        |0.106.0                  |Unknown     |Unknown              |
|scilab-bin.out             |2027.0.0                 |CEF         |Chrome 146.0.7680.179|
|kdePackages.qtwebengine.out|6.140.0-rc               |CEF         |Chrome 140.0.733     |
|publii.out                 |0.48.2                   |Electron    |Electron 43.8.6      |
|obs-studio.out             |32.2.2                   |Unknown     |Unknown              |
|nwjs.out                   |0.119.2                  |Unknown     |Unknown              |
|nwjs-sdk.out               |0.119.2                  |Unknown     |Unknown              |
|nextcloud-talk-desktop.out |2.3.3                    |Electron    |Electron 44.4.5      |
|linux-wallpaperengine.out  |0.0.1-unstable-2026-06-09|CEF         |Chrome 135.0.7049.52 |
|keybase-gui.out            |6.6.3                    |Electron    |Electron 39.2.7      |
|joplin-desktop.out         |3.7.22                   |Electron    |Electron 43.8.3      |
|jetbrains.jdk.out          |25.0.3-b508.4            |CEF         |Chrome 144.0.7559.172|
|jetbrains.jdk-21.out       |21.0.10-b1163.110        |CEF         |Chrome 144.0.7559.172|
|jetbrains.jcef.out         |1207                     |CEF         |Chrome 144.0.7559.172|
|jetbrains.jcef-21.out      |1207                     |CEF         |Chrome 144.0.7559.172|
|emuflight-configurator.out |0.4.3                    |Unknown     |Unknown              |
|electron-bin.out           |43.8.3                   |Electron    |Electron 43.8.3      |
|electron_44-bin.out        |44.9.3                   |Electron    |Electron 44.9.3      |
|deezer-enhanced.out        |1.5.1                    |Electron    |Electron 37.10.3     |
|cef-binary.out             |151.3.16                 |CEF         |Chrome 151.0.7922.109|
|betaflight-configurator.out|10.10.0                  |Unknown     |Unknown              |
|athas.out                  |0.7.2                    |CEF         |Chrome 146.0.7680.165|

Additional packages (did not match the nix-locate search):

- [x] pulsar
- [ ] sidequest

## Unfree packages to check
via `rg -U '(?s)fetchurl.*libdrm' --files-with-matches` with a bit of manual filtering

- [ ] discord
- [ ] android-studio
- [ ] bluemail
- [ ] hey-mail
- [ ] zoom-us
- [ ] tk-safe
- [ ] viviladi
- [ ] viber
- [ ] tana
- [ ] ticktick
- [x] rgp
- [ ] nordpass
- [ ] qq
- [ ] staruml
- [ ] binaryninja-free
- [ ] feishu
- [ ] lightworks
- [ ] xmind
- [ ] airtame
- [ ] tradingview
- [ ] unityhub
- [ ] snapmaker-luban
- [ ] teamspeak6-client
- [ ] mdk-sdk
- [ ] foxglove-studio
- [ ] wemeet
- [ ] webex
- [ ] wechat-uos
- [ ] webull-desktop
- [ ] intel-oneapi-toolkit
- [ ] azuredatastudio
- [ ] burpsuite
- [ ] plex-htpc
- [ ] mullvad-browser
- [ ] ddcutil
- [ ] mutter48
- [ ] plasticity
- [ ] plex-desktop
- [ ] dyalog
- [ ] multiviewer-for-f1
- [ ] mutter
- [ ] microsoft-edge
- [ ] mongodb-compass
- [ ] spotify
- [ ] todesk
- [ ] appgate-sdp

|     attribute      |        Version         |Electron/CEF|CEF/Electron Version |
|--------------------|------------------------|------------|---------------------|
|android-studio      |2026.1.3.8              |Unknown     |Unknown              |
|bluemail            |1.140.93                |Electron    |Electron 25.8.4      |
|hey-mail            |1.3.7                   |Electron    |Electron 43.4.1      |
|zoom-us             |7.1.5.4332              |Unknown     |Unknown              |
|tk-safe             |26.2.6                  |Electron    |Electron 40.8.5      |
|viber               |27.3.0.2                |CEF         |Chrome 108.0.5359.98 |
|tana                |1.520.0                 |Electron    |Electron 39.2.6      |
|ticktick            |8.0.10                  |Electron    |Electron 39.8.7      |
|rgp                 |2.7                     |Unknown     |Unknown              |
|nordpass            |7.6.18                  |Unknown     |Unknown              |
|qq                  |3.2.32-2026-08-12       |Electron    |Electron 40.0.0      |
|staruml             |7.1.0                   |Electron    |Electron 29.4.6      |
|binaryninja-free    |6.0.10601               |Unknown     |Unknown              |
|feishu              |7.66.11                 |CEF         |Chrome 76.0.3809.132 |
|lightworks          |2025.2                  |Unknown     |Unknown              |
|xmind               |26.01.03145-202510170359|Electron    |Electron 36.9.4      |
|airtame             |4.16.0                  |Electron    |Electron 29.1.0      |
|tradingview         |3.4.0                   |Electron    |Electron 41.7.1      |
|unityhub            |3.19.5                  |Electron    |Electron 42.4.1      |
|teamspeak6-client   |6.0.0-beta4.1           |CEF         |Chrome 146.0.7680.0  |
|mdk-sdk             |0.37.0                  |Unknown     |Unknown              |
|foxglove-studio     |2.56.0                  |Electron    |Electron 42.2.0      |
|wemeet              |3.26.10.401             |CEF         |Chrome 87.0.4280.144 |
|webex               |46.8.0.35631            |CEF         |Chrome 141.0.7390.123|
|wechat-uos          |4.1.1.7                 |Unknown     |Unknown              |
|intel-oneapi-toolkit|2026.0.1.27             |Electron    |Electron 42.0.0      |
|azuredatastudio     |1.49.1                  |Electron    |Electron 25.9.8      |
|burpsuite           |2026.8                  |Unknown     |Unknown              |
|plex-htpc           |1.71.1                  |Unknown     |Unknown              |
|mullvad-browser     |15.0.21                 |Unknown     |Unknown              |
|ddcutil             |2.2.7                   |Unknown     |Unknown              |
|mutter48            |48.7                    |Unknown     |Unknown              |
|plasticity          |26.1.4                  |Electron    |Electron 26.6.9      |
|plex-desktop        |1.112.0                 |Unknown     |Unknown              |
|multiviewer-for-f1  |2.8.4                   |Electron    |Electron 43.0.0      |
|mutter              |50.4                    |Unknown     |Unknown              |
|microsoft-edge      |152.0.4191.66           |CEF         |Chrome 152.0.0.0     |
|mongodb-compass     |1.49.15                 |Electron    |Electron 43.4.1      |
|spotify             |1.2.95.453.g0eeebbed    |CEF         |Chrome 146.0.7680.179|
|todesk              |4.7.2.0                 |Unknown     |Unknown              |
|appgate-sdp         |6.5.4                   |Electron    |Electron 36.9.2      |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559231
