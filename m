From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Wed, 23 Sep 2026 22:54:43 +0000
Message-ID: <566346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566346
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages_22.compiler-rt-no-libc` does not build on aarch64-linux, which takes `llvmPackages_22.libcxx`, `libcxxClang` and `clangUseLLVM` down with it (same for `llvmPackages_23` and `llvmPackages_git`). Hydra has no aarch64-linux build of any of those jobs, while the `llvmPackages_21` ones build.

Cause: llvm/llvm-project#161751 (in 22.1.0 and later) removed the `__has_include(<sys/auxv.h>)` guards from the AArch64 LSE-atomics and FMV feature detection in `compiler-rt/lib/builtins/cpu_model/aarch64.c`. The no-libc variant has no libc headers, so the file fails with
```
compiler-rt/lib/builtins/cpu_model/aarch64.c:51:10: fatal error: 'sys/auxv.h' file not found
```
Fix: in the existing `!haveLibc` block of `compiler-rt/default.nix`, restore the guards with a `substituteInPlace`, gated on Linux, aarch64 and LLVM >= 22. (The Linux part matters: Darwin builds `compiler-rt-no-libc` without a libc as well, and without it every `llvmPackages_{22,23}` derivation on aarch64-darwin would rebuild for no effect, which is what the first eval of this PR showed.) That gives the LLVM 21 behaviour back: LSE detection is skipped and `__aarch64_have_lse_atomics` stays false when there is no libc. The FMV branch is already compiled out in this configuration by `COMPILER_RT_DISABLE_AARCH64_FMV` (ded560caff58, same block, same gate). The substituted line is identical in 22.1.8, 23.1.0 and the git snapshot (two occurrences each), so `--replace-fail` covers all three.

Only `compiler-rt-no-libc` and what is built on top of it change, and only on aarch64-linux. Checked with `nix-instantiate` against master for LLVM 21, 22, 23 and git: `compiler-rt-libc`, `clang`, `libllvm`, `lld` and the stdenv keep their derivations; nothing changes on x86_64-linux or on aarch64-darwin.

Fixes #495155. Upstream context: llvm/llvm-project#127227 (acyclic compiler-rt/libc bootstrap) and llvm/llvm-project#152394 (proposed no-libc-headers build mode, still open); until something like that lands, restoring the LLVM 21 guard is the smallest change that keeps the no-libc build working.

Context: this came out of packaging `redpanda-server`, which is built with `llvmPackages_22.libcxxClang`; with this fix it builds and passes its NixOS test natively on aarch64-linux.

## Things done

- Built on platform:
  - [x] x86_64-linux (no derivation changes; `nixpkgs-review` reports nothing to rebuild)
  - [x] aarch64-linux (Raspberry Pi 5): `llvmPackages_22.compiler-rt-no-libc`, `llvmPackages_22.libcxx`, `llvmPackages_23.compiler-rt-no-libc`, `llvmPackages_23.libcxx` build; without the change `llvmPackages_23.compiler-rt-no-libc` fails with the error above. A full application (`redpanda-server`, libc++ 22, ~8,600 Bazel actions) builds against the result and passes its NixOS VM test.
  - [ ] aarch64-darwin (not affected: the change is gated on `isLinux`; eval shows no darwin rebuilds)
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.redpanda-server` (from the companion PR) on aarch64-linux against a libc++ 22 built with this change.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (x86_64-linux: nothing to rebuild.)
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`. (No binaries; the resulting libc++ links and runs `redpanda-server`.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs. (`treefmt --ci` and `./ci/nixpkgs-vet.sh master` clean.)
- [x] Follows the [automation/AI policy]. Written with Claude Code (Claude Fable 5.1), `Assisted-by:` trailer on the commit; this description was drafted the same way. The author reviewed the change and ran the builds above.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566346
base-commit: eb3ff3867951afb55e73df5e348b7dbc78f26985
