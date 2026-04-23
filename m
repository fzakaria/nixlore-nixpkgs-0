From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: packaging Hammerspoon source build
Date: Thu, 23 Apr 2026 02:07:54 +0000
Message-ID: <512622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512622
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can package Hammerspoon build from source. (PoC at https://github.com/viraptor/nixpkgs/tree/hammerspoon-swbuild) Most of this will also unblock other packages which currently require xcode environment. For that to work a few things need to be done:

New packages required (done, but need cleanup), https://github.com/NixOS/nixpkgs/pull/512835:
- [x] derq reimplementation (commit 7c3d66ff4eba8995fd9a6085d82db89669b1c30a)
- [x] intentbuilderc reimplementation (commit 86aa77eeb4ea6c0ec2f46c1897cfd5c5b7124bdb)
- [x] appintentsmetadataprocessor reimplementation (commit 5a7541bad3ab8dacf8c96d7bafba9070694b0b27)

Updates to existing packages:
- [ ] xcbuild - archived project, needs forking
- either:
  - [ ] rcodesign - implement codesign-compatible interface https://github.com/indygreg/apple-platform-rs/issues/24
  - [ ] sigtool - implement missing features
- [x] actool - maintained by me, easy https://github.com/NixOS/nixpkgs/pull/512767
- [x] ibtool - maintained by me, easy https://github.com/NixOS/nixpkgs/pull/512784

Required other work:
- [ ] swift-build update from @reckenrode (`swift-update-mk2` branch) https://github.com/NixOS/nixpkgs/issues/343210
- [ ] my fixes for swift-build (after new packages land)
- [ ] hammerspoon build script that replaces the `openssl -C` call

Side quest - changing xcbuild requires a lot of rebuilds which I don't believe are actually necessary. Some can be changed to use the independent re-plistbuddy and actool. Some just need to be verified:
- [ ] akkoma-admin-fe
- [ ] apple-sdk
- [ ] bootstrap_cmds
- [ ] code-server
- [ ] dotnet
- [ ] grafana
- [ ] joplin-cli
- [ ] joplin-desktop
- [ ] modrinth-app-unwrapped
- [ ] openorienteering-mapper
- [ ] rstudio
- [ ] swift
- [ ] swiftpm
- [ ] vscode-js-debug
- [x] dolphin-emu https://github.com/NixOS/nixpkgs/pull/513342
- [x] mactracker https://github.com/NixOS/nixpkgs/pull/513284
- [x] misskey https://github.com/NixOS/nixpkgs/pull/513342
- [x] numpy1 https://github.com/NixOS/nixpkgs/pull/513342
- [x] numpy2 https://github.com/NixOS/nixpkgs/pull/513342
- [x] php https://github.com/NixOS/nixpkgs/pull/513115
- [x] pinentry https://github.com/NixOS/nixpkgs/pull/513342
- [x] rapidapi https://github.com/NixOS/nixpkgs/pull/513288
- [x] scipy https://github.com/NixOS/nixpkgs/pull/513115
- [x] spidermonkey https://github.com/NixOS/nixpkgs/pull/513115
- [x] actual-server - needed (gyp)
- [x] caffeine - needed
- [x] choose-gui - needed
- [x] conan - needed
- [x] contacts - needed
- [x] ghidra - xcrun needed
- [x] hidapi - needed
- [x] marktext - broken
- [x] moltenvk - xcodebuild needed
- [x] n8n - needed
- [x] qt-5 - needed
- [x] qt-6 - needed
- [x] skia - needs xcrun
- [x] switchaudio-osx - needed
- [x] vulkan-caps-viewer - needed
- [x] zig - needed (maybe...)

Finally:
- [ ] hammerspoon itself

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512622
