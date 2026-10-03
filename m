From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-server: fix darwin build, add aarch64-darwin
Date: Sat, 03 Oct 2026 00:07:06 +0000
Message-ID: <569624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569624
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build of `code-server` fails, and `aarch64-darwin` is missing from `meta.platforms`. This PR fixes the build and adds the platform.

Upstream builds macOS releases in CI (the `package-macos` job in [`release.yaml`](https://github.com/coder/code-server/blob/main/.github/workflows/release.yaml)) and ships `macos-amd64` and `macos-arm64` tarballs with every release. nixpkgs listed `x86_64-darwin` until #541145 removed it treewide. `aarch64-darwin` was never listed, so the package became Linux-only.

Changes:

- **`@parcel/watcher`:** the darwin step copied `prebuilds/darwin-x64/node.napi.glibc.node`, which no longer exists in `@parcel/watcher` 2.5.6. The step now builds the module from source with `node-gyp`. Upstream's macOS release job also builds native modules from source (`npm_config_build_from_source: true`), and so does `openvscode-server`.
- **`kerberos`:** it failed to compile on darwin with `'gssapi/gssapi.h' file not found`, because the nixpkgs Apple SDK has no `usr/include/gssapi`. `libkrb5` is now a build input on all platforms, as in `openvscode-server`.
- **`meta.platforms`:** add `aarch64-darwin`.

Moving `libkrb5` changes the order of `buildInputs` on Linux, so the Linux derivation rebuilds once. Nothing else changes on Linux.

AI disclosure: I used Claude Code (Claude Opus 5.5) to find the cause of the failure, write the change, and draft this description. I reviewed the change and this description before submitting.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569624
base-commit: 4379d026b3ff838d5a8655451280c4fdf2e3e96a
