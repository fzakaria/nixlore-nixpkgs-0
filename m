From: "smorin" <smorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Sat, 30 May 2026 22:18:30 +0000
Message-ID: <526149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149
X-GitHub-Login: smorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds two new packages:

- **`togl`** — a CLI for toggling code comments (commenting/uncommenting line ranges and named marker sections) across many languages. Installs the `toggle` and `togl` binaries (same behaviour under either name).
- **`libtogl`** — the project's ABI-stable C library exposing the same engine over a C FFI, with a multi-output layout (`out` = shared library; `dev` = static library + `togl.h` header + `pkg-config` file).

Upstream: https://github.com/smorin/toggle (v0.5.0). License: MIT. Both packages are maintained by `smorin` (already in the maintainer list).

The two packages share the same source and `cargoHash` (single virtual Cargo workspace); `togl` builds `-p togl-cli` and `libtogl` builds `-p togl-ffi`.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
  - [ ] aarch64-linux
  - [ ] x86_64-linux
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (yes)
- [x] Ran `nixpkgs-review` — merges cleanly on current `master`; impacted packages are exactly `togl` and `libtogl`; all outputs (`togl`, `libtogl`, `libtogl.dev`) build
- [x] Tested execution of all binary files: `togl --version` → `togl 0.5.0`; subcommands present in `--help`
- [x] `libtogl` verified: shared lib in `$out/lib`, static lib + `togl.h` + `togl.pc` (`Version: 0.5.0`) in `$dev`
- [x] Formatted with `nixfmt-rfc-style`
- [x] Meta set (`description`, `homepage`, `changelog`, `license`, `maintainers`, `mainProgram` / `pkgConfigModules`, `platforms`)
- [x] Fits the guidelines in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/).

---
Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526149
base-commit: 7fdd47d7616c31d5ba547ec650fa9107107167e7
