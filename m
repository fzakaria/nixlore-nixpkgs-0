From: "vicrodh" <vicrodh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qbz: 2.0.2 -> 2.1.2
Date: Tue, 08 Sep 2026 06:38:54 +0000
Message-ID: <561161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561161
X-GitHub-Login: vicrodh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update qbz 2.0.2 -> 2.1.2 (this PR now targets 2.1.2; the 2.1.0 bump it started as was never merged).

2.1 moves the frontend from Slint to Qt Quick, so the derivation builds with qt6.qmake and wrapQtAppsHook and drops clang and the Slint graphics closure. It also builds qbzd, so both released binaries are packaged (this was the review point on #542241). 2.1.2 is the second maintenance release of that line.

Changelog: https://github.com/vicrodh/qbz/releases/tag/v2.1.2

Hashes are from the published v2.1.2 tag. I could not run a full local build here (the final rustc link is too large for this machine), so I verified what I could and left the full build to ofborg: nix-instantiate with allowAliases = false, nixfmt-rfc-style, and the vendored cargoDeps build (nix-build -A qbz.cargoDeps).

This PR was prepared with AI assistance (Codex and Claude Code).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561161
base-commit: 4288114100b90b2aa93cf2a3455762c8bfd02e25
