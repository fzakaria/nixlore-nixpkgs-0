From: "abc12345d" <abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keifu: use system oniguruma and use vendored libgit2
Date: Tue, 17 Nov 2026 23:59:22 +0000
Message-ID: <589694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589694
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build failures after [#537108](https://github.com/NixOS/nixpkgs/pull/537108) (`cargoSetupHook` forcing system libraries):
- Add `oniguruma` to `buildInputs` to satisfy `RUSTONIG_SYSTEM_LIBONIG=1` required by `onig_sys`.
- Set `export LIBGIT2_NO_VENDOR=0` in `preBuild` (and remove unused `libgit2` from `buildInputs`) because `keifu 0.7.0` locks `libgit2-sys 0.17.0+1.8.1` (which requires   `libgit2 >= 1.8.1, < 1.9.0`), which is incompatible with Nixpkgs' `libgit2 1.9.7`.

Disclaimer: This PR was created with the assistance of AI - Gemini 4 Argon.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/589694
base-commit: 237b1e65803c68c11c3bdec4645c3e4efb1685ae
