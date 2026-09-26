From: "LCS-Dev-Ergos" <LCS-Dev-Ergos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_23.{llvm,clang,lldb}-manpages: fix build
Date: Sat, 26 Sep 2026 19:30:38 +0000
Message-ID: <567225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567225
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man pages for LLVM 23 don't build at the moment: `llvm-manpages`, `clang-manpages` and `lldb-manpages` all fail on Hydra, on Linux and Darwin alike (for example https://hydra.nixos.org/build/346619722, https://hydra.nixos.org/build/346619685 and https://hydra.nixos.org/build/346824230), with the same error:
```
  File ".../lldb/docs/conf.py", line 17, in <module>
    from llvm_sphinx import *  # see llvm-project/utils/docs/README.md
ModuleNotFoundError: No module named 'llvm_sphinx'
```
LLVM 23 moved the Sphinx configuration that all the subprojects share into `utils/docs` at the root of the monorepo, and every `docs/conf.py` now imports it. Upstream, `AddSphinxTarget.cmake` puts it on `PYTHONPATH` as `${LLVM_MAIN_SRC_DIR}/../utils/docs`. In our builds that path doesn't lead to the monorepo: the sources we unpack for each package are a subset without `utils/docs`, and for LLDB `LLVM_MAIN_SRC_DIR` even comes from LLVM's own build directory.

So this exports `PYTHONPATH` with `${monorepoSrc}/utils/docs` in `preBuild` for the three manpage variants, only for LLVM >= 23. CMake appends its own entry, so ours comes first. I went with `preBuild` rather than copying `utils/docs` into each `src`, because it keeps the sources untouched and the change self-contained in the `enableManpages` overrides.

Nothing else is rebuilt: `llvmPackages_23.{llvm,clang,lldb}` and the manpages of older releases keep the same derivations. Only `llvmPackages_23.*-manpages` and `llvmPackages_git.*-manpages` change.

On aarch64-darwin all three build now, in about two minutes together, and produce the same set of pages as LLVM 22 (60 for LLVM against 59 in 22, 2 for Clang, 1 for LLDB), which render fine. While scanning the rest of the LLDB docs Sphinx prints some autodoc warnings about the `lldb` Python module not being importable; they're not fatal and don't affect `lldb.1`.

This is a follow-up to #567008, where the review turned up the `lldb-manpages` failure; the two changes are independent.

I used Claude Code (Claude Opus 5.5) to help track down the cause and prepare this change; I reviewed the diff, the builds and the generated man pages myself before opening it.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567225
base-commit: f9bce96a417afbb9c64725f8727e42efafeafc21
