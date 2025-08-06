From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gpt4all-cuda
Date: Wed, 06 Aug 2025 01:05:34 +0000
Message-ID: <431315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431315
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Try to install gpt4all-cuda

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/9sq2fdq0z5ch1jlf96mynlkvzlkvdfhw-gpt4all-3.9.0.drv' failed with exit code 2;
       last 25 log lines:
       >    noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
       >                                            ^
       >
       > /nix/store/3frw08bbqrhwj19rqk1gc6iihri5wziw-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(705): error: expected a ")"
       >    noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
       >                                               ^
       >
       > make[2]: *** [llmodel/CMakeFiles/ggml-mainline-cuda.dir/build.make:216: llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/clamp.cu.o] Error 2
       > [ 29%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxzipwriter.cpp.o
       > [ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcellformula.cpp.o
       > 49 errors detected in the compilation of "/build/source/gpt4all-backend/deps/llama.cpp-mainline/ggml/src/ggml-cuda/concat.cu".
       > make[2]: *** [llmodel/CMakeFiles/ggml-mainline-cuda.dir/build.make:231: llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/concat.cu.o] Error 2
       > [ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcolor.cpp.o
       > [ 30%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxdocpropscore.cpp.o
       > [ 31%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxnumformatparser.cpp.o
       > make[1]: *** [CMakeFiles/Makefile2:1561: llmodel/CMakeFiles/ggml-mainline-cuda.dir/all] Error 2
       > [ 31%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxtheme.cpp.o
       > [ 31%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxcelllocation.cpp.o
       > [ 32%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxdocument.cpp.o
       > [ 32%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxconditionalformatting.cpp.o
       > [ 32%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxrelationships.cpp.o
       > [ 32%] Building CXX object deps/QXlsx/QXlsx/CMakeFiles/QXlsx.dir/source/xlsxutility.cpp.o
       > [ 32%] Linking CXX static library libQXlsxQt6.a
       > [ 32%] Built target QXlsx
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/9sq2fdq0z5ch1jlf96mynlkvzlkvdfhw-gpt4all-3.9.0.drv
error: 1 dependencies of derivation '/nix/store/bwagfws5gb25ay7lgxwviwi0ys766qdp-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/81z5mc2yb53g25bw6fnbrmpjglw9j3az-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7b32v7ghxkgxj7pd8zqmygd52n2vr2q5-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/clp7if83a4kz5jwj5imw2vvznk6g3jbz-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y2sqhx7gv1a9jqhigsh8vkf77lm45ncv-nixos-system-tank0-25.05.20250804.ce01dae.drv' failed to build
```
### Additional context

nixOS 25.05 stable
Linux kernel 6.16.0
nvidia-x11-570.153.02-6.16

### System metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`
```
### Notify maintainers

@Titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431315
