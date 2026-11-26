From: "Konakonai" <Konakonai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lanner: init at 0.2.0
Date: Thu, 26 Nov 2026 21:22:20 +0000
Message-ID: <593856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593856
X-GitHub-Login: Konakonai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Lanner](https://github.com/Konakonai/lanner) (`0.1.0`), a native GTK 4 and libadwaita desktop app (and CLI) written in Rust that reads local logs from AI coding agents (Claude Code, Codex, Antigravity, Grok Build, Pi) to show token usage, estimated cost, cache savings, response latency (TTFT), and decode speed (tok/s).

Disclosure: I am the upstream author of Lanner and intend to maintain this package in Nixpkgs. Claude Code (Claude Opus 5.5) assisted with drafting the Nix expression and maintainer entry, as noted in the commit trailers; all changes were reviewed and tested locally.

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

Testing performed:
- Built `lanner` with sandboxing enabled on `x86_64-linux` (unit tests, `versionCheckHook`, `desktop-file-validate`, and `appstreamcli validate --no-net` all pass in `doCheck` / `doInstallCheck`).
- Verified `./result/bin/lanner` GUI launch on Wayland (Niri) as well as `lanner --version`, `lanner report`, and `lanner status`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/593856
base-commit: 5ef681707f53ca8bf9029bbcc4f4946888fd54c2
