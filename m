From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] submersion: init at 1.8.5.9757
Date: Tue, 24 Nov 2026 16:36:57 +0000
Message-ID: <592638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592638
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

[Submersion](https://submersion.app) is an open-source dive log for scuba divers. It downloads dives from dive computers via libdivecomputer, keeps track of gear and dive sites, and provides decompression and gas analysis. It is a Flutter application licensed under GPL-3.0-or-later.

Upstream: https://github.com/submersion-app/submersion

### Why unfree

Offline map caching (`flutter_map_tile_caching`) depends on `objectbox_flutter_libs`, which pulls in `objectbox-c`, a proprietary library distributed only as a prebuilt binary. This is handled with a local custom source builder, following the same approach as `pkgs/by-name/bl/bluebubbles`.

### Prebuilt binaries

`meta.sourceProvenance` includes `binaryNativeCode` for:

- `objectbox-c` 4.3.1
- `libsqlcipher`, provided by the existing dart `sqlite3` builder
- ONNX Runtime 1.28.0 (MIT), taken from the official NuGet package, x86_64-linux only

ONNX Runtime powers marine life recognition (`packages/submersion_vision`). The upstream build hook downloads it at build time; the local builder prefetches the package and replaces only the download step, so upstream's SHA-256 checks still run. The `onnxruntime` package from nixpkgs is not used because it is at 1.27.1, while the app requires the 1.28 API.

### Separate `dart.sqlite3` commit

Adds the `libsqlcipher` hashes for sqlite3 3.5.1, which are identical to those for 3.5.0. It does not cause rebuilds of other packages.

### Testing on a window manager without a desktop environment (e.g. i3)

- A Secret Service provider (e.g. gnome-keyring) is needed for `flutter_secure_storage`.
- `xdg-desktop-portal` is needed for the file picker.

### AI usage disclosure

**Tool:** Claude Code with `claude-opus-5-5`.

**Used for:** writing `package.nix`, the local builders
(`objectbox_flutter_libs.nix`, `submersion_vision.nix`) and the `sqlite3`
hashes; debugging build errors (webkitgtk, objectbox, build_runner,
ONNX Runtime).

**Review:** I read and understand all changes.

**Verification:** built on `x86_64-linux`; launched the
app and tested keyring, folder picker; ran `nixfmt`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592638
base-commit: 157d6b0a8e3fcdb9884e0324a362434965974104
