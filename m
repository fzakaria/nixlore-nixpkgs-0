From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-llvm: clang++ -fsycl cannot see <sycl/sycl.hpp>
Date: Fri, 06 Nov 2026 08:34:55 +0000
Message-ID: <583925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583925
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang++ -fsycl` from `intel-llvm` 7.2.0 does not search `<sycl/sycl.hpp>`.

I hit this on a new NixOS 26.05 box with an Arc Pro B70, building oneDNN with `-DDNNL_GPU_RUNTIME=SYCL`. `include/oneapi/dnnl/dnnl_sycl.hpp` guards the include like this:
```c++
#if __has_include(<sycl/sycl.hpp>)
#include <sycl/sycl.hpp>
#else
#error "Unsupported compiler"
#endif
```
`__has_include` is false, so the build stops at that `#error`. The header is on disk, in the `dev` output. A direct compile fails the same way:
```console
$ nix shell nixpkgs#intel-llvm
$ printf '#include <sycl/sycl.hpp>\nint main() { return 0; }\n' > sycl.cpp
$ echo "NIX_CFLAGS_COMPILE=[$NIX_CFLAGS_COMPILE]"
NIX_CFLAGS_COMPILE=[]
$ clang++ -fsycl -c sycl.cpp
sycl.cpp:1:10: fatal error: 'sycl/sycl.hpp' file not found
```
`-isystem` for `intel-llvm.dev/include` gets past that and then fails in `sycl/detail/cl.h`:
```
fatal error: 'CL/cl.h' file not found
```
`-isystem` for `opencl-headers` as well compiles the file.

`extraPackages` already lists `unwrapped.dev` and `propagatedBuildInputs` (`zlib`, `libedit`, `opencl-headers`). The setup hook turns those into `NIX_CFLAGS_COMPILE` inside `intel-llvm.stdenv`, which is why `tests.nix` can include `<sycl/sycl.hpp>`. `nix-support/cc-cflags` does not list them. On this wrapper it is the gcc toolchain, `-nostdlibinc`, and `-resource-dir`. `nix shell` never fills `NIX_CFLAGS_COMPILE`, so the driver never sees the headers.

#495872 hit the setup-hook side of this with `strictDeps = true`. The workaround there was to add `intel-llvm` to `buildInputs` until the wrapper is fixed. The `libsycl-*.bc` symlink in #578539 is separate: that one is the device-library search path.

`pkgs.onednn` is still built CPU-only. This is just the compiler wrapper.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583925
