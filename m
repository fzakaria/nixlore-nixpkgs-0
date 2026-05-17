From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aerion: init at 0.3.2
Date: Sun, 17 May 2026 14:52:05 +0000
Message-ID: <521267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Motivation / Package Info**
Init `aerion` at version 0.3.2.
Aerion is a standalone, lightweight e-mail client inspired by Geary, built with Wails (Go/Svelte).
Homepage: https://github.com/hkdb/aerion

**Note to reviewers regarding OAuth Credentials:**
Aerion relies on hardcoded OAuth client IDs for Gmail and Microsoft login. Since Nix builds from source in a pure sandbox, these API keys are naturally missing, which disables the OAuth UI.

To solve this in unprivileged build environments (like Flathub and Nix), the upstream developer officially provides a shim binary (`flathub-build-env`) in their GitHub Releases. The application is explicitly hardcoded to look for this binary at `filepath.Join(filepath.Dir(exe), "aerion-creds")` to load the keys dynamically.

This derivation uses `fetchurl` to grab the respective architecture's official shim and places it in `$out/bin/aerion-creds`. This restores full OAuth functionality while maintaining source build purity.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521267
base-commit: 165c00d42701fcd650520483564a3b2fae892a8f
