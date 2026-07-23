From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clice: init at 0-unstable-2026-07-22
Date: Thu, 23 Jul 2026 15:28:25 +0000
Message-ID: <544899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544899
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add [clice](https://github.com/clice-io/clice), a next-generation C++ language server built on LLVM/Clang.

clice is packaged against its own prebuilt LLVM/Clang fork (clice-io/clice-llvm) rather than nixpkgs `llvmPackages`, because it depends on Clang internals that diverge from upstream LLVM. All third-party dependencies (spdlog, CRoaring, flatbuffers, kotatsu and its transitive deps) are prefetched and injected via `FETCHCONTENT_SOURCE_DIR_*` flags, making the build fully hermetic.

There is no tagged release yet — this packages upstream master commit `694c07a` (2026-07-22). Once a tagged release is available, switch to `fetchFromGitHub { tag = ... }` and drop the date suffix.

Note: `meta.platforms = lib.platforms.linux` because clice-llvm only publishes prebuilt binaries for linux x64.

## Things done

- [x] Tested using sandboxing (enabled by default on Linux)
- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux *(clice-llvm prebuilt unavailable)*
  - [ ] x86_64-darwin *(clice-llvm prebuilt unavailable)*
  - [ ] aarch64-darwin *(clice-llvm prebuilt unavailable)*
- [x] Tested execution of all binary files in `./result/bin/` — `clice --version` prints `clice version 0.1.0`; `clice --help` lists the `serve`, `query`, `index`, `doc`, `worker` subcommands
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Resolves #371320

---

This contribution was prepared with assistance from opencode (glm-5.2). All code and the commit message were reviewed by a human before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544899
base-commit: aeec517ab6fec42800dd2f39bc61b2fa18710984
