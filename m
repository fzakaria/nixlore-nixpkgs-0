From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] airlock: add missing runtime QML dependencies
Date: Wed, 07 Oct 2026 09:49:00 +0000
Message-ID: <571239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571239
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Airlock's QML components (`LavaLamp.qml`, `Colours.qml`, `LoadingIndicator.qml`, `SchemePickerModal.qml`) depend on `M3Shapes` and Caelestia QML plugins provided by `caelestia-shell`. Without these in `QML2_IMPORT_PATH`, `astra-airlock` fails to launch with errors such as:
```
ERROR: caused by @components/LavaLamp.qml[5:1]: module "M3Shapes" is not installed
```

This PR adds `caelestia-shell` to `airlock`'s inputs and adds its plugin and `m3shapesModule` paths to `QML2_IMPORT_PATH`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in `nixos/tests`.
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571239
base-commit: e499c555cfea18eda4e06cf0aae9fb45ed25cb7e
