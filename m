From: "alejandroqh" <alejandroqh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] term39: 1.5.1 -> 1.6.0, add darwin support
Date: Sun, 13 Sep 2026 15:17:44 +0000
Message-ID: <562914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562914
X-GitHub-Login: alejandroqh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update term39 to 1.6.0 and enable it on darwin.

Changelog: https://github.com/alejandroqh/term39/releases/tag/v1.6.0

The second commit adds `x86_64-darwin` / `aarch64-darwin` to `platforms`. On macOS term39 authenticates the lockscreen through a native authenticator rather than PAM (upstream only pulls in the `pam-client` crate on Linux/FreeBSD/NetBSD), so `pam` and `rustPlatform.bindgenHook` become Linux-only inputs. Two unit tests are skipped on darwin because the sandbox hides what they check: `lockscreen::auth::macos_auth::tests::test_get_username` reads `$USER`, which is unset, and `lockscreen::auth::macos_auth::tests::test_macos_available` checks for `/usr/bin/dscl`, which is not visible. The Linux build is unchanged apart from the version bump.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/562914
base-commit: e672874fb21fb6004084a4625ca6ea46e95a556b
