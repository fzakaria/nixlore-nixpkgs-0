From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ladybird: build for baseline CPU instead of native
Date: Thu, 05 Nov 2026 06:56:59 +0000
Message-ID: <583489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583489
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ladybird` from cache.nixos.org crashes on startup with `SIGILL` on x86_64 CPUs without AVX-512:

```
$ Ladybird
fish: Job 1, 'Ladybird' terminated by signal SIGILL (Illegal instruction)
```

The faulting instruction is an AVX-512 one in the Rust URL parser in `liblagom-webcommon.so`:

```
#3 liburl_rust::url::parser::run_basic_url_parser (liblagom-webcommon.so.0 + 0x62dd9d)

62dd9d: 62 72 7d 48 5a 1d c9   vbroadcasti32x4 0x1176c9(%rip),%zmm11
```

Tested CPU: Intel Core i5-12450HX (Alder Lake, no AVX-512).

### Root cause

Unless `ENABLE_CI_BASELINE_CPU` is set, `Meta/CMake/compile_options.cmake` builds for the host CPU:

```cmake
elseif (NOT CMAKE_CROSSCOMPILING)
    add_cxx_compile_options(-march=native)
    set(RUSTC_TARGET_CPU_FLAGS -Ctarget-cpu=native)
endif()
```

The cc-wrapper strips `-march=native` from C/C++ builds, but `-Ctarget-cpu=native` is passed to rustc unchanged. The Rust parts of the Hydra-built binary therefore use whatever instructions the builder machine supports.

### Fix

Set `ENABLE_CI_BASELINE_CPU=ON`. Upstream provides this option for distributable builds. It targets `x86-64-v2` on x86_64 and `armv8.2-a` on aarch64, for both C++ and Rust.

### Verification

- Built the package and ran `./result/bin/Ladybird --temporary-profile https://example.com`: it starts and runs without crashing.
- Ran `objdump -d` on every `lib/liblagom-*.so` and looked for `%zmm` registers. Only `liblagom-imagedecoders.so` still has AVX-512 code. That code is in the `jxl`/`jxl_simd` crates' explicitly multiversioned `avx512` functions, which are selected at runtime by CPU feature detection.

### AI disclosure

I used Claude Code (claude-opus-5-5) to diagnose the crash (coredump, disassembly, reading the upstream CMake), draft the change and this description, and run the build and checks above. I reviewed the change and the verification results myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583489
base-commit: 02f90a87cdef44d47d40505c11002a62b22b960e
