From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bintools-wrapper: speed up the rpath search and resolve library directories as the kernel does
Date: Tue, 27 Oct 2026 21:30:23 +0000
Message-ID: <579802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579802
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replaces #566486 (reverted in #577372).
- Replaces the core of #553221.
- Fixes #545973.

To decide whether a `-L` directory is in the store, and so belongs in the rpath, ld-wrapper canonicalizes it with `realpath -s` and then follows it while it is a symlink outside the store. Since #472652 that has been wrong in several ways, and slow:

- After following a symlink, it set `dir="dir2"` (the literal string), so a symlink into the store was never added to the rpath; a relative target would also have been resolved against the current directory.
- It ignored symlinks in ancestor directories (`-L/build/link/lib` with `/build/link` → `/nix/store/…-foo`).
- `realpath -s` removes `link/..` without following `link`, though the kernel applies `..` to the symlink’s target, so the wrapper could look at a different directory than the one the linker searched, inside the store as well as outside.
- It ran `realpath` for every `-L` directory of every link (#545973).

The first commit resolves the path one component at a time in bash (`resolveLibDir` in `wrapper-common/utils.bash`), following each symlink as the kernel does, except that in the store a symlink not followed by `..` is kept as is, so symlinks between store paths still don’t leak their targets into the rpath (#454199), and the store and its ancestors are never resolved, as `realpath -s` didn’t, so the store is still recognized when `/nix` is a symlink (`NIX_IGNORE_SYMLINK_STORE`). Like the linker and `realpath -s`, it takes a relative path (as in `ld -L lib`) from the working directory. It runs no `realpath` at all, and `readlink` only to follow a symlink. The second commit skips `-L` directories already looked at, as #553221 proposed (keeping the directory glob, as requested in its review). The third returns a store path with no `.`, `..` or empty components right away, since there is nothing in it to resolve. The fourth globs only `*.so*` in each directory, since every library ld-wrapper looks for matches that.

Testing:

- `tests.cc-wrapper.default` gains checks for a symlink with an absolute target and one with a relative target (from #566486), an ancestor symlink, `..` after a symlink outside the store and inside it, that a symlink between store paths is kept in the rpath, that a store whose parent is a symlink is still recognized, and that relative `-L` directories are resolved from the working directory. The current staging wrapper fails them; this passes.
- For 156,159 random paths (4 seeds × 20,000, each tried absolute and, where possible, relative to its base directory) through a fixture with relative, absolute, chained, dangling and `..` symlinks inside and outside a fake store, `resolveLibDir` names the same directory as the kernel for all 8,435 that exist, with no `.` or `..` left in any result. Except where it keeps a store symlink not followed by `..` (1,749 of them), its result is in the store exactly when the kernel’s is. The same holds when the fake store is reached through a symlinked parent, as with `/nix` → elsewhere, where the first version of this PR put none of the paths in the store into it.
- `hello`, `zlib`, `xz`, `expat`, `libffi`, `libpng`, `sqlite` and `python3Minimal` rebuilt with the staging wrapper and with this branch have identical `RUNPATH`s in all 80 ELF files with one.
- The third commit’s shortcut gives the same result as the full walk for 30,000 paths: 3,000 store `lib` paths and variants of each with `/`, `//`, `/.`, `/..`, `/../lib` or a rewritten `/nix/store` prefix.
- Timings in a VM where starting a process is slow (medians of 5–7 runs, link step only). Linking an empty C program with only `-L` directories:

  | `-L` directories | `staging` | [#553221](https://github.com/NixOS/nixpkgs/pull/553221) | this PR |
  |---|---|---|---|
  | none | 64 ms | 35 ms | 35 ms |
  | 500 different | 1.5 s | 91 ms | 148 ms |
  | 1500 different | 5.0 s | 194 ms | 404 ms |
  | 200 different, each 8 times | 5.2 s | 166 ms | 183 ms |

  Linking a shared object with 1500 different store `-L` directories and `-l` for some number of real libraries in them:

  | `-l` libraries | `staging` | [#553221](https://github.com/NixOS/nixpkgs/pull/553221) | this PR |
  |---|---|---|---|
  | 50 | 5.3 s | 738 ms | 643 ms |
  | 200 | 5.5 s | 2.1 s | 1.0 s |
  | 400 | 6.4 s | 4.0 s | 1.8 s |

  The difference between the two is how they find which directories have the libraries being linked. This PR lists each directory once, as `staging` does and as requested in [#553221](https://github.com/NixOS/nixpkgs/pull/553221)’s review, while [#553221](https://github.com/NixOS/nixpkgs/pull/553221) checks for each library in each directory. Listing costs about the same however many libraries are linked, while the checks cost about 4 µs per directory and library here, so [#553221](https://github.com/NixOS/nixpkgs/pull/553221) is faster with many directories and few libraries, and this PR from about 30 libraries on. Most of the rest of the time is the linker itself (about 1.5 s with 400 libraries). All three give identical `RUNPATH`s in every case.

These were tested by swapping only `ld-wrapper.sh` and `utils.bash` into `nixpkgs-unstable`’s `stdenv` wrappers (identical to `staging`’s), so everything else came from the cache.

This PR was prepared with Claude Code (claude-opus-5-5), as disclosed in the commits’ `Assisted-by:` trailers; I reviewed the changes and test results.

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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579802
base-commit: 9b5a82b605446bfeec3057f674be38967fe59807
