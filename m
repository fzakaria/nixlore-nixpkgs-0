From: "nightness" <nightness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] denext: init at 4.25.3
Date: Mon, 07 Dec 2026 17:32:20 +0000
Message-ID: <598840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598840
X-GitHub-Login: nightness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[denext](https://denext.dev) is a write-once framework for Deno: one app ships to the web, iOS, Android and the desktop. Its API is surface-compatible with React and Next.js's App Router.

This packages the prebuilt `denext` CLI from each GitHub release (`x86_64-linux`, `aarch64-linux`, `x86_64-darwin`, `aarch64-darwin`). It also packages denext's own Deno build (`denext-deno-toolchain`, MIT, from Brainwires/deno), which the CLI otherwise downloads on first use. The wrapper hands it over through `DENEXT_PACKAGED_TOOLCHAIN`, so the CLI downloads nothing. The CLI first checks that the toolchain's `deno --version` names the pinned build.

- Binaries: `sourceProvenance = binaryNativeCode`. The CLI is a `deno compile` program, so it is not stripped. On Linux, `autoPatchelfHook` points it at Nix's glibc and libgcc.
- `sources.json` holds every version, URL and SRI hash. `update.sh` copies the one denext's release publishes to https://github.com/Brainwires/nix-denext. That repository's CI checks the same derivation on each release: it runs `nix flake check` and `nix build`, and on Linux and macOS it builds a fresh app with the packaged toolchain.
- Adds myself (nightness) to `maintainer-list.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (`versionCheckHook`; an app scaffolded and built)
- [x] Fits CONTRIBUTING.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598840
base-commit: 2c451a8bd2c1e85d58c2c56eb9defc7002d70e1e
