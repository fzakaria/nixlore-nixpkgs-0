From: "ajbarryiii" <ajbarryiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.triton-bin: fix CUDA library directory fallback
Date: Mon, 26 Oct 2026 23:01:42 +0000
Message-ID: <579427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579427
X-GitHub-Login: ajbarryiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel's `libcuda_dirs()` substitution returns the string `/run/opengl-driver/lib/libcuda.so`. Triton expects a list of directories and expands this string into individual linker search paths (`-L/ -Lr -Lu -Ln ...`), so fresh CUDA helper compilation fails. The substitution also removes the `TRITON_LIBCUDA_PATH` override. This caused a real GPU training failure with Triton 3.7.1 and remains reproducible with 3.8.0.

Use the NixOS driver directory as the fallback in Triton's existing override expression, preserving its original list return. Add a GPU-independent `passthru.tests.libcuda-dirs` regression covering unset and empty overrides, an explicit override containing spaces, and forwarding through `library_dirs()`.

The faulty substitution was introduced in f012a712b4576d41bccf8b4a791f581f7fd4c347 (#504354).

Validation on x86_64-linux with Triton 3.8.0 and Python 3.14.8:

- The new regression fails against the original package with `AssertionError: /run/opengl-driver/lib/libcuda.so` and passes with this change. The package and test were built with sandboxing enabled:

  ```sh
  nix-build -A python3Packages.triton-bin.tests.libcuda-dirs --arg config '{ allowUnfree = true; }'
  ```
- A fresh-cache discovery and JIT smoke test passed on an NVIDIA GeForce RTX 5090 (driver 595.71.05), with no preloaded CUDA library, no PyTorch, and `LD_LIBRARY_PATH`, `LD_PRELOAD`, and `TRITON_LIBCUDA_PATH` unset. A separate process running the original package failed CUDA discovery as expected. With this change, Triton tried `libcuda.so.1`, then successfully discovered `/run/opengl-driver/lib/libcuda.so.1` through the directory fallback, compiled new `cuda_utils` and kernel `.cubin` files, and returned all 1,025 output values correctly. The observed compiler command includes `-L/run/opengl-driver/lib` with no character-sized path flags. The test script and invocation are included below.
- `nixfmt --check` and `git diff --check` pass. Full dependent rebuilds with `nixpkgs-review` have not been run.

AI assistance disclosure: OpenAI Codex (GPT-6.1 Sol) assisted with investigation, code, regression and GPU smoke tests, the commit message, and this PR description. Automated verification used the package contract test, the CUDA-driver discovery and JIT smoke test below, `nixfmt`, and `git diff --check`. This PR is a draft for the author's review before marking it ready for merge.

Fresh-cache GPU smoke test
Save the following script as `/tmp/triton-libcuda-smoke.py`, then run from this checkout on a CUDA-capable NixOS host:
```sh
nix-shell -E 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.mkShell { packages = [ pkgs.stdenv.cc (pkgs.python3.withPackages (ps: [ ps.triton-bin ])) ]; }' --run 'env -u LD_LIBRARY_PATH -u LD_PRELOAD -u PYTHONPATH -u TRITON_LIBCUDA_PATH python /tmp/triton-libcuda-smoke.py'
```
```python
"""Exercise automatic CUDA discovery and fresh-cache JIT without preloading."""
import ctypes
import json
import os
from pathlib import Path
import sys
import tempfile

# Set this before importing Triton so neither kernels nor cuda_utils can be reused.
cache = Path(tempfile.mkdtemp(prefix="triton-libcuda-jit-"))
os.environ["TRITON_CACHE_DIR"] = str(cache)
os.environ.pop("TRITON_LIBCUDA_PATH", None)
assert not list(cache.iterdir())

compiler_commands = []
cuda_load_attempts = []


def audit(event, args):
    if event == "ctypes.dlopen" and args[0] and "libcuda.so" in str(args[0]):
        cuda_load_attempts.append(str(args[0]))
        print("CUDA discovery attempt:", args[0], flush=True)
    if event == "subprocess.Popen":
        argv = args[1]
        if isinstance(argv, (list, tuple)) and any(str(arg).startswith("-L") for arg in argv):
            compiler_commands.append(list(argv))
            print("compile:", json.dumps(argv), flush=True)


sys.addaudithook(audit)

import triton
import triton.language as tl
from triton.backends.nvidia import driver

assert "torch" not in sys.modules
assert "libcuda.so" not in Path("/proc/self/maps").read_text(), "CUDA already loaded"
print("CUDA initially loaded: false", flush=True)

if "--expect-inactive" in sys.argv:
    active = driver.CudaDriver.is_active()
    assert not active, "The original package unexpectedly discovered CUDA"
    print(json.dumps({"status": "expected discovery failure reproduced",
                      "triton": triton.__file__,
                      "cuda_load_attempts": cuda_load_attempts}, indent=2), flush=True)
    sys.exit(0)

assert driver.libcuda_dirs() == ["/run/opengl-driver/lib"], driver.libcuda_dirs()
print("triton:", triton.__version__, "from:", triton.__file__, flush=True)
print("libcuda_dirs:", driver.libcuda_dirs(), "cache:", cache, flush=True)

# Resolve the real lazy runtime driver BEFORE any explicit CUDA library load.
# This performs backend detection and compiles/loads cuda_utils itself.
launcher_cls = triton.runtime.driver.active.launcher_cls
assert cuda_load_attempts[:2] == ["libcuda.so.1", "/run/opengl-driver/lib/libcuda.so.1"], cuda_load_attempts
assert "libcuda.so" in Path("/proc/self/maps").read_text()
print("Automatic CUDA discovery and helper initialization passed:", launcher_cls.__name__, flush=True)

# The driver has now been discovered and loaded by Triton. Bind the already
# loaded library by SONAME solely to allocate buffers and inspect the result.
cuda = ctypes.CDLL("libcuda.so.1")


def call(name, argtypes, *args):
    fn = getattr(cuda, name)
    fn.argtypes = argtypes
    fn.restype = ctypes.c_int
    code = fn(*args)
    if code:
        raise RuntimeError(f"{name} failed with CUDA error {code}")


@triton.jit
def fill_kernel(address, size: tl.constexpr, BLOCK: tl.constexpr):
    ptr = tl.cast(address, tl.pointer_type(tl.int32))
    offsets = tl.program_id(0) * BLOCK + tl.arange(0, BLOCK)
    tl.store(ptr + offsets, offsets * 3 + 7, offsets < size)


call("cuInit", [ctypes.c_uint], 0)
device = ctypes.c_int()
call("cuDeviceGet", [ctypes.POINTER(ctypes.c_int), ctypes.c_int], ctypes.byref(device), 0)
name = ctypes.create_string_buffer(256)
call("cuDeviceGetName", [ctypes.c_void_p, ctypes.c_int, ctypes.c_int], name, len(name), device)
context = ctypes.c_void_p()
call("cuDevicePrimaryCtxRetain", [ctypes.POINTER(ctypes.c_void_p), ctypes.c_int], ctypes.byref(context), device)
call("cuCtxSetCurrent", [ctypes.c_void_p], context)
size = 1025  # Exercise a masked tail as well as full blocks.
result = (ctypes.c_int32 * size)()
address = ctypes.c_uint64()
call("cuMemAlloc_v2", [ctypes.POINTER(ctypes.c_uint64), ctypes.c_size_t], ctypes.byref(address), ctypes.sizeof(result))
try:
    fill_kernel[(triton.cdiv(size, 256),)](address.value, size, BLOCK=256)
    call("cuCtxSynchronize", [])
    call("cuMemcpyDtoH_v2", [ctypes.c_void_p, ctypes.c_uint64, ctypes.c_size_t], result, address, ctypes.sizeof(result))
    assert list(result) == [i * 3 + 7 for i in range(size)]
finally:
    call("cuMemFree_v2", [ctypes.c_uint64], address)
    call("cuDevicePrimaryCtxRelease_v2", [ctypes.c_int], device)

artifacts = sorted(str(p.relative_to(cache)) for p in cache.rglob("*") if p.is_file())
assert any("cuda_utils" in p and p.endswith(".so") for p in artifacts), artifacts
assert any(p.endswith(".cubin") for p in artifacts), artifacts
assert compiler_commands, "No fresh host compilation observed"
assert any("-L/run/opengl-driver/lib" in command for command in compiler_commands)
assert all(arg not in {"-L/", "-Lr", "-Lu", "-Ln"} for command in compiler_commands for arg in command)
print(json.dumps({"status": "passed", "gpu": name.value.decode(), "elements": size,
                  "cache": str(cache), "artifacts": artifacts,
                  "compiler_commands": compiler_commands,
                  "cuda_load_attempts": cuda_load_attempts, "preloaded": False}, indent=2), flush=True)
```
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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579427
base-commit: aa9a49c49f1d6df6ccdfd6a90501644d44aadb23
