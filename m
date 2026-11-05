From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oxidezap: init at 0-unstable-2026-11-01
Date: Thu, 05 Nov 2026 11:52:52 +0000
Message-ID: <583588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583588
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [OxideZap](https://github.com/oxidezap/client), an unofficial WhatsApp client written in Rust. Build the desktop GUI, daemon and CLI together, install the upstream icon and matching desktop entry, and wrap the GUI with its dynamically loaded graphics libraries.

Pin the November 1 revision because the following upstream revision requires Rust 1.99.1, ahead of the compiler in this base. Use system SQLite and Opus, thin LTO, and test-only font configuration. Resolve the three tray status icons to absolute paths in `adwaita-icon-theme-legacy`, since a tray host may lack these generic icon names and upstream supplies no pixmap fallback.

Earlier third-party packaging exists in [schphe/config](https://github.com/schphe/config/blob/b12ab0ba57a979f03a592ad6131acb97417c3c21/feats/whatsapp/default.nix).

Prepared with OpenAI Codex (GPT-6), including the package, proposal text and local verification scripts. The commits include Assisted-by trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583588
base-commit: 1da668522e7a7588d391b0ceb513a0d0de885d0e
