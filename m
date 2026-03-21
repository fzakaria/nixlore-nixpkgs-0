From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Sat, 21 Mar 2026 16:16:57 +0000
Message-ID: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a Cargo project contains multiple bare git sources (no explicit rev, branch or tag) for the same repo, the lockfile entry looks like:
```toml
[[package]]
name = "cosmic-settings-daemon"
version = "0.1.0"
source = "git+https://github.com/pop-os/dbus-settings-bindings#0fa672f8dadb884001ef9a251b149ed432879629"

[[package]]
name = "cosmic-dbus-a11y"
version = "0.1.0"
source = "git+https://github.com/pop-os/dbus-settings-bindings#3b86984332be2c930a3536ab714b843c851fa8ca"
```
The new vendor code (#387337) treats each unique source string as a separate source:
```toml
[source.original-source-git-5]
git = "https://github.com/pop-os/dbus-settings-bindings"
replace-with = "vendored-source-git-5"

[source.original-source-git-7]
git = "https://github.com/pop-os/dbus-settings-bindings"
replace-with = "vendored-source-git-7"
```
```
error: source `original-source-git-7` defines source
  https://github.com/pop-os/dbus-settings-bindings,
  but that source is already defined by `original-source-git-5`
note: Sources are not allowed to be defined multiple times.
```
This change de-duplicates by selector, matching what `cargo vendor` does.

Encountered this issue while trying to build `cosmic-settings-daemon`.

cc: @TomaSajt

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501979
base-commit: 5d60a6b173d58cb8a9c2ff3642ab3fdd1f5fca84
