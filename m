From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torch: fix on aarch64-linux
Date: Tue, 02 Sep 2025 10:00:33 +0000
Message-ID: <439489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Currently fails with:
```
FAILED: [code=1] caffe2/CMakeFiles/torch_cpu.dir/__/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp.o
/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/g++ -DAT_BUILD_ARM_VEC256_WITH_SLEEF -DAT_PER_OPERATOR_HEADERS -DBUILD_ONEDNN_GRAPH -DCAFFE2_BUILD_MAIN_LIB -DCAFFE2_PERF_WITH_S>
In file included from /build/pytorch/aten/src/ATen/TensorIterator.h:8,
                 from /build/pytorch/build/aten/src/ATen/UfuncCPUKernel_add.cpp:5,
                 from /build/pytorch/build/aten/src/ATen/UfuncCPUKernel_add.cpp.SVE256.cpp:1:
/build/pytorch/c10/util/FunctionRef.h: In static member function ‘static Ret c10::function_ref<Ret(Params ...)>::callback_fn(intptr_t, Params ...) [with Callable = at::native::SVE256::VectorizedL>
/build/pytorch/c10/util/FunctionRef.h:45:3: error: unrecognizable insn:
   45 |   }
      |   ^
(insn 830 829 831 78 (set (reg:VNx8BF 1345 [ _765 ])
        (unspec:VNx8BF [
                (reg:VNx8BF 1351)
                (reg:VNx8BF 1352)
            ] UNSPEC_IORF)) "/build/pytorch/aten/src/ATen/cpu/vec/sve/vec_bfloat16.h":228:31 discrim 1 -1
     (nil))
during RTL pass: vregs
/build/pytorch/c10/util/FunctionRef.h:45:3: internal compiler error: in extract_insn, at recog.cc:2812
0x1ed3ea7 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, std::__va_list*, diagnostic_t)
        ???:0
0x1ed46ef internal_error(char const*, ...)
        ???:0
0x7886bb fancy_abort(char const*, int, char const*)
        ???:0
0x7863fb _fatal_insn(char const*, rtx_def const*, char const*, int, char const*)
        ???:0
0x78642f _fatal_insn_not_found(rtx_def const*, char const*, int, char const*)
        ???:0
0xf0b523 extract_insn(rtx_insn*)
        ???:0
0xc3588b (anonymous namespace)::pass_instantiate_virtual_regs::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/&gt; for instructions.
```
Backported the fix from https://github.com/pytorch/pytorch/pull/157867.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439489
base-commit: 7e2191d43fd7e99138013a592218ae88e12ae066
