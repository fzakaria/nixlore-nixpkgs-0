From: "yjymosheng" <yjymosheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocs: add missing qtscxml dependency
Date: Fri, 04 Dec 2026 08:14:19 +0000
Message-ID: <597403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597403
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Abstract

Add `qtscxml` so the graph editor canvas works.
```
org.kde.rocs.graphtheory.general: "qrc:/org/kde/rocs/Scene.qml:9:1: module \"QtQml.StateMachine\" is not installed\n"
```
The image below shows the difference in the application UI.

https://github.com/user-attachments/assets/936f3282-3d79-46c6-bbd6-984d62cc0442

## How I found the problem

I found the package while browsing software on <https://search.nixos.org/packages>. When I ran it, the terminal printed an error (`is not installed`):

https://github.com/user-attachments/assets/9c1f9fa6-0ffe-41f9-aa9e-8bb6db1f6a97
```
[nix-shell:~]$ rocs 
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/assignvaluesplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/generategraphplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/transformedgesplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/assignvaluesplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/generategraphplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/nix/store/217fshxhdc0j25j70lxvyyj5j2lw1fwa-rocs-26.08.3/lib/qt-6/plugins/rocs/editorplugins/transformedgesplugin.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
org.kde.rocs.graphtheory.general: Loaded editor plugin: "assignvaluesplugin"
org.kde.rocs.graphtheory.general: Loaded editor plugin: "generategraphplugin"
org.kde.rocs.graphtheory.general: Loaded editor plugin: "graphlayoutplugin"
org.kde.rocs.graphtheory.general: Loaded editor plugin: "transformedgesplugin"
org.kde.rocs.graphtheory.general: "qrc:/org/kde/rocs/Scene.qml:9:1: module \"QtQml.StateMachine\" is not installed\n"
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.kde.rocs'")
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
Requested MSAA sample count 16 but supported sample counts are QList(1, 2, 4, 8) , using sample count 8 instead
^C
```
So I added the dependency, saw the UI change, and started preparing this PR.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597403
base-commit: 204789f8b38ed4fe2e6dedc965b81c2aedc9bafe
