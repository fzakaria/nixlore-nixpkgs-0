From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3: drop toolchain references from the LTO libpython on darwin
Date: Fri, 02 Oct 2026 14:17:46 +0000
Message-ID: <569465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569465
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin, every `python3` depends at runtime on `clang-wrapper`, `apple-sdk`, `llvm` and `cctools`, so the closure is **1.3 GiB**, almost all of it toolchain (aarch64-darwin `python3-3.14.7`, `/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-…`).

**Cause:** CPython on darwin is built `--with-lto`, so the static `lib/python3.14/config-3.14-darwin/libpython3.14.a` is an archive of LLVM bitcode (189 members). Its string tables hold store paths without the leading `/nix/`:
```
...PyType_GetTypeDataSizestore/v1zb8pq…-clang-wrapper-21.1.8/resource...
```
The existing postInstall `nuke-refs` pass over `config-*` (#51668) only matches complete `/nix/store/<hash>-` paths, so these survive (the archive contains 0 full `/nix/store/` occurrences). Nix's reference scanner only needs the hash, so it keeps the toolchain in the runtime closure.

**Fix:** for clang LTO builds, rewrite the remaining `store/<hash>-` occurrences in `libpython*.a` in place. The replacement has the same length, so the bitcode stays valid. GCC builds are untouched: the `python3` drvPath is unchanged on x86_64-linux and aarch64-linux, so this only rebuilds darwin.

**Verification (aarch64-darwin):**
- closure `1.3 GiB → 138.9 MiB`; no clang, apple-sdk, llvm or cctools left in `nix path-info -r`
- all 189 archive members still parse with `llvm-dis` (llvm 21), and `llvm-nm` lists 2962 defined symbols
- `python3 -c 'import ssl, sqlite3, ctypes, zlib, lzma, bz2'` works

I built and tested it on top of `nixpkgs-unstable` (b6c8664de9b6), where everything except python3 was cached, then cherry-picked it cleanly onto `staging`, where it evaluates on aarch64-darwin and x86_64-linux.

## Things done

- Built on platform:
  - [ ] x86_64-linux (drv unchanged)
  - [ ] aarch64-linux (drv unchanged)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure:** the investigation, the patch, the commit message and this description were produced with Claude Code (Claude Opus 5.5). The commit carries an `Assisted-by:` trailer. This PR is a draft until I have reviewed it myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569465
base-commit: c80a207452c7a1fcd7fe3c38f075a4ade96fa286
