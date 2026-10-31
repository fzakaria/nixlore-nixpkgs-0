From: "nuclearcanopy" <nuclearcanopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: 7.1 -> 7.2
Date: Sat, 31 Oct 2026 11:30:12 +0000
Message-ID: <579415.c6542799931@nixpkgs.nixlore.dev>
In-Reply-To: <579415@nixpkgs.nixlore.dev>
References: <579415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579415#issuecomment-6542799931
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol Checked. On nixpkgs it's the inverse of your ubuntu output: it finds all the binaries but not the library.

Tool paths (the three store paths are llvm's `dev`, `out` and `lib` outputs; clang and the translator are separate packages):

```
-- Using llvm-config: /nix/store/yg3r0wzp22jg3gyhwccnivs6iphkn51y-llvm-21.1.8-dev/bin/llvm-config
-- llvm-config's LLVM_BINDIR is: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin
-- llvm-config's LLVM_LIBDIR is: /nix/store/mr6cbi3rdy6w5y4cd6875gf4y0pqn0jf-llvm-21.1.8-lib/lib
-- llvm-config's LLVM_INCLUDE_DIRS is: /nix/store/yg3r0wzp22jg3gyhwccnivs6iphkn51y-llvm-21.1.8-dev/include
-- Searching for Host LLVM binaries in /nix/store/yg3r0wzp22jg3gyhwccnivs6iphkn51y-llvm-21.1.8-dev/bin
-- Found clang: /nix/store/4gx4yp2c373nkrsw31lizxgb8vmpzq88-clang-pocl/bin/clang
-- Found clang++: /nix/store/4gx4yp2c373nkrsw31lizxgb8vmpzq88-clang-pocl/bin/clang++
-- Found opt: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/opt
-- Found llc: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/llc
-- Found llvm-as: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/llvm-as
-- Found llvm-dis: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/llvm-dis
-- Found llvm-link: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/llvm-link
-- Found llvm-spirv: /nix/store/vlr23v9vv9lxlf1y1b7g21n96azsd4x3-SPIRV-LLVM-Translator-21.1.0/bin/llvm-spirv
-- Found spirv-link: /nix/store/z5hs3p3inrq3w8cv71jycz7l4y3ny5xk-spirv-tools-1.4.363.0/bin/spirv-link
-- Found FileCheck: /nix/store/19bnwrkj363vlbi4l02i6bs33xyvimql-llvm-21.1.8/bin/FileCheck
-- LLVM IR checks enabled.
```

SPIR-V:

```
-- Using Target llvm-spirv: /nix/store/vlr23v9vv9lxlf1y1b7g21n96azsd4x3-SPIRV-LLVM-Translator-21.1.0/bin/llvm-spirv
-- Found Target spirv-link: /nix/store/z5hs3p3inrq3w8cv71jycz7l4y3ny5xk-spirv-tools-1.4.363.0/bin/spirv-link
-- LLVMSPIRV library NOT found: LLVM_SPIRV_INCLUDEDIR-NOTFOUND | LLVM_SPIRV_LIB-NOTFOUND

[...]

-- HAVE_LLVM_SPIRV: 1
-- HAVE_LLVM_SPIRV_LIB:
-- HAVE_LLVM_SPIRV_LIB_ERROR_HANDLING: 0

[...]

-- ENABLE_SPIRV: ON
```

llvmspirvlib misses because `SetupLLVMSPIRV.cmake` searches only `${LLVM_INCLUDE_DIRS}` and `${LLVM_LIBDIR}` with `NO_DEFAULT_PATH`, and the unversioned fallback is skipped when a version-matching `llvm-spirv` binary was found. nixpkgs packages the translator separately, so it is never under llvm's own include/lib. 7.1 on master configures the same way (`HAVE_LLVM_SPIRV_LIB: 0`), so this is status quo rather than something 7.2 changed.

The binary path does work at runtime: `clinfo` on this build reports `cl_khr_il_program` and `IL version: SPIR-V_1.5 ... SPIR-V_1.0`, and a `clCreateProgramWithIL` + `clBuildProgram` + `clEnqueueNDRangeKernel` roundtrip on a kernel built with `clang -target spir64-unknown-unknown` + `llvm-spirv` returns correct results.

It is wireable with two more cache vars:

```nix
"LLVM_SPIRV_INCLUDEDIR" = "${lib.getDev spirv-llvm-translator}/include/LLVMSPIRVLib";
"LLVM_SPIRV_LIB" = "${lib.getLib spirv-llvm-translator}/lib/libLLVMSPIRVLib.so";
```

I built that too, and it gives your configuration:

```
-- found Maximum SPIRV version supported by libLLVMSPIRV: 67072
-- LLVMSPIRV library found: /nix/store/vlr23v9vv9lxlf1y1b7g21n96azsd4x3-SPIRV-LLVM-Translator-21.1.0/include/LLVMSPIRVLib | /nix/store/vlr23v9vv9lxlf1y1b7g21n96azsd4x3-SPIRV-LLVM-Translator-21.1.0/lib/libLLVMSPIRVLib.so
-- libLLVMSPIRV is too old to select the reader's error handling; it will terminate the process on a module it cannot accept
-- HAVE_LLVM_SPIRV_LIB: ON
-- HAVE_LLVM_SPIRV_LIB_ERROR_HANDLING: 0
```

`libpocl.so` then links `libLLVMSPIRVLib.so.21.1` with a working rpath, and the same IL roundtrip passes. Do you want it in this PR, or as a separate one? The one thing that gives me pause is that warning: our translator is 21.1.0, which has no `setErrorHandlingKind`, so the lib path can `exit()` the calling process on a module it rejects, where the binary path only fails the build. I fed a Vulkan compute shader to both builds and pocl's own SPIR-V parser rejected it with `CL_INVALID_OPERATION` before the translator saw it, so I could not actually trigger the `exit()`.

On fixing the cmake files: nixpkgs' llvm already reports correct per-directory paths, both from llvm-config (`--bindir` -> `out`, `--libdir` -> `lib`, `--includedir` -> `dev`) and in `LLVMConfig.cmake` (`LLVM_TOOLS_BINARY_DIR`, `LLVM_LIBRARY_DIR`, `LLVM_INCLUDE_DIR`). What cannot be made correct is `--prefix` / `LLVM_INSTALL_PREFIX`, because with split outputs there is no single prefix containing everything (llvm-config answers `dev`, `LLVMConfig.cmake` answers `out`). So the fixable parts look pocl-side to me:

- `cmake/LLVM.cmake` searches for host binaries in `dirname(llvm-config)` rather than `${LLVM_BINDIR}` when not cross-compiling. Using `LLVM_BINDIR` would find opt/llc/llvm-as/llvm-dis/llvm-link/FileCheck here with no `HOST_*` overrides at all, leaving only clang and the SPIR-V tools.
- `cmake/SetupLLVMviaCMake.cmake` derives clang's cmake dir as a sibling of llvm's and passes `NO_DEFAULT_PATH`, which is what makes the `find_package` path fatal here. nixpkgs ships `ClangConfig.cmake` in clang's own dev output, and that output is already on cmake's prefix path during the build, so dropping `NO_DEFAULT_PATH` (keeping the sibling dir as a `HINTS`) would make the cmake path work with split packages.
- `SetupLLVMSPIRV.cmake` could take a prefix hint for LLVMSPIRVLib, or fall back to default search paths, instead of looking only under llvm's include/lib.

I can file those upstream if that is useful.
