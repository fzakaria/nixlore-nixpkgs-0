From: "TheLimifiedLime" <TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] filen-desktop: 3.0.53 -> 3.0.55, fix runtime issues
Date: Tue, 08 Dec 2026 03:50:05 +0000
Message-ID: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `filen-desktop: 3.0.53 -> 3.0.55`. Changelog: https://github.com/FilenCloudDienste/filen-desktop/compare/v3.0.53...v3.0.55

It also pins to electron_43 to fix a runtime issue caused after `app.isUnityRunning()`  [was removed in electron 44](https://www.electronjs.org/blog/electron-44-0#removed-unity-desktop-environment-support-on-linux). Another patch will likely be needed if upstream doesn't bump the electron version by the time 43 is EOL but I believe this is fine for the time being.

Lastly, it also fixes the app being unable to find the rclone binary, as it originally failed with:
```
Error occurred in handler for 'restartNetworkDrive': Error: Bundled rclone binary not found: /nix/store/g109f35qg8sxv78yhyilh5n5qz2jl4z0-electron-unwrapped-43.8.12/libexec/electron/resources/app.asar.unpacked/bin/rclone/rclone-linux-amd64. The build step must place it there (spec §11).
    at installRcloneBinary (/nix/store/n2v5d94655xy2467pkypg9d8w3a75ihj-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/lib/rclone/binary.js:218:15)
    at async RcloneManager.buildNetworkDrive (/nix/store/n2v5d94655xy2467pkypg9d8w3a75ihj-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/lib/rclone/manager.js:286:28)
    at async RcloneManager.startNetworkDrive (/nix/store/n2v5d94655xy2467pkypg9d8w3a75ihj-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/lib/rclone/manager.js:431:26)
    at async RcloneManager.restartNetworkDrive (/nix/store/n2v5d94655xy2467pkypg9d8w3a75ihj-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/lib/rclone/manager.js:470:9)
    at async /nix/store/n2v5d94655xy2467pkypg9d8w3a75ihj-filen-desktop-3.0.53/share/filen-desktop/resources/app.asar/dist/ipc/index.js:538:13
    at async Session.<anonymous> (node:electron/js2c/browser_init:2:119550)
```
after searching in the wrong location. Fixes the network drive, webdav, and S3 features.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599058
base-commit: d16bac8cb52058cd5a263695977399a1f0554488
