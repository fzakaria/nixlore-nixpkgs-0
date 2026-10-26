From: "nuclearcanopy" <nuclearcanopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pocl: 7.1 -> 7.2
Date: Mon, 26 Oct 2026 22:26:16 +0000
Message-ID: <579415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579415
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7.2, pocl's cmake build prefers `find_package(LLVM CONFIG)` over llvm-config, then assumes Clang's cmake config and every host LLVM tool (opt, llc, llvm-as, llvm-dis, llvm-link, FileCheck, llvm-spirv, spirv-link) sit next to llvm-config under the same install prefix. nixpkgs splits llvm's dev output (llvm-config, cmake files) from its main output (the tool binaries) and ships clang as an entirely separate package, so none of that holds.

Forces the llvm-config path via `WITH_LLVM_CONFIG` and pre-sets every `HOST_*` cache var pocl's cmake would otherwise search for, so `find_program()`/`find_llvm_program_or_die()` short-circuit instead of failing. The old CLANG/CLANGXX cache vars are dropped since pocl's cmake no longer reads them at all in 7.2.

> [!NOTE]
> **AI disclosure:** this patch and this description were written with Claude Code (Claude Sonnet 5, `claude-sonnet-5`). I reviewed the diff in full, understand it, and take full responsibility for its correctness.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

Note: the package's own `doInstallCheck`/`installCheckPhase` (runs `poclcc` against a real OpenCL kernel) ran and passed as part of the build.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579415
base-commit: 95d9e90bc9ed2de72ba9cad2f0652bb8431acfcd
