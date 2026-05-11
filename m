From: "Sandesh282" <Sandesh282@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] crimson, raleway, geist-font: use installFonts hook
Date: Mon, 11 May 2026 19:08:14 +0000
Message-ID: <519116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519116
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #495640.

The `installFonts` hook (#484477) finds font files by extension recursively and installs them to the correct `$out/share/fonts/<format>` paths, removing per-package `install -D -m444` boilerplate. These three are clean cases: OTF/TTF only, no woff complications, so no `webfont` output is needed.

- **crimson**: hook finds OTFs under `Desktop Fonts/OTF/` recursively; `postInstall` kept to install the README doc
- **raleway**: TTF and OTF both handled by hook; entire `installPhase` dropped; converted `rec` to `finalAttrs`
- **geist-font**: OTFs found recursively under `sourceRoot = "."`; `installPhase` dropped

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519116
base-commit: 1f3661533a9ec5bf2e363c8980ca4864879dbacf
