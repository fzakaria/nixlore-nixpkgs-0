From: "1ay1" <1ay1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] agentty: init at 0.2.6
Date: Tue, 07 Jul 2026 00:20:56 +0000
Message-ID: <539107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539107
X-GitHub-Login: 1ay1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `agentty` — a native C++26 terminal coding agent (single fully-static binary, sandboxed by default, one-command SSH air-gap). https://github.com/1ay1/agentty

Packaged as `pkgs/by-name/ag/agentty/package.nix`. agentty is a C++26 project (it requests `std::expected` / `std::format` via CMake's `cxx_std_26`), which needs a very recent GCC not reliably available across nixpkgs' supported stdenvs — so this installs the upstream fully-static musl release binary via `fetchurl` rather than compiling from source. `sourceProvenance = [ binaryNativeCode ]` is set accordingly. Supports `x86_64-linux` and `aarch64-linux`.

The `version` and both SRI hashes are rendered per-release from upstream's single source of truth (`project(agentty VERSION …)` in CMakeLists.txt), so version bumps re-pin the file mechanically.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] `meta.description` is set and follows the [guidelines](https://nixos.org/manual/nixpkgs/unstable/#chap-conventions)
- [x] `meta.license` fits the upstream license (MIT)
- [x] `meta.maintainers` is set (empty for now — happy to take a maintainer if a committer prefers)
- [x] `meta.mainProgram` is set
- [x] `meta.sourceProvenance` is set (`binaryNativeCode`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Add a :+1: [reaction] to [pull requests you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539107
base-commit: 60f3895575454da666c053dd7fa08778269f908d
