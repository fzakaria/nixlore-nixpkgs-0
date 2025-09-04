From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.linuxPackages_latest.nvidia_x11_latest_open
Date: Thu, 04 Sep 2025 02:58:10 +0000
Message-ID: <440039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440039
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A pkgsLLVM.linuxPackages_latest.nvidia_x11_latest_open`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/wpmx5dgihp3kkxf98qz2y7cndm7v05al-nvidia-open-x86_64-unknown-linux-gnu-6.16.4-575.64.05.drv'.
Reason: builder failed with exit code 2.
Output paths:
  /nix/store/p3lmxbhsama3zyrs99xxxi61crvjp3w4-nvidia-open-x86_64-unknown-linux-gnu-6.16.4-575.64.05
Last 25 log lines:
>       |          ^~~~~~~~~~
>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/hopper_shaders.xz
>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/blackwell_shaders.xz
>  [ nvidia-modeset    ]  XZ           _out/Linux_x86_64/gb20x_shaders.xz
>  [ nvidia-modeset    ]  CC           ../common/shared/nvstatus/nvstatus.c
> 1 error generated.
> make[1]: *** [Makefile:203: _out/Linux_x86_64/g_access_cntr_buffer_nvoc.o] Error 1
> make[1]: Leaving directory '/build/source/src/nvidia'
> make: *** [Makefile:34: src/nvidia/_out/Linux_x86_64/nv-kernel.o] Error 2
> make: *** Waiting for unfinished jobs....
>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF16UI.c
> ../common/softfloat/source/8086-SSE/s_commonNaNToF16UI.c:37:10: fatal error: 'stdint.h' file not found
>    37 | #include <stdint.h>
>       |          ^~~~~~~~~~
> 1 error generated.
>  [ nvidia-modeset    ]  CC           ../common/softfloat/source/8086-SSE/s_commonNaNToF32UI.c
> make[1]: *** [Makefile:217: _out/Linux_x86_64/s_commonNaNToF16UI.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> ../common/softfloat/source/8086-SSE/s_commonNaNToF32UI.c:37:10: fatal error: 'stdint.h' file not found
>    37 | #include <stdint.h>
>       |          ^~~~~~~~~~
> 1 error generated.
> make[1]: *** [Makefile:217: _out/Linux_x86_64/s_commonNaNToF32UI.o] Error 1
> make[1]: Leaving directory '/build/source/src/nvidia-modeset'
> make: *** [Makefile:46: src/nvidia-modeset/_out/Linux_x86_64/nv-modeset-kernel.o] Error 2
For full logs, run:
 nix log /nix/store/wpmx5dgihp3kkxf98qz2y7cndm7v05al-nvidia-open-x86_64-unknown-linux-gnu-6.16.4-575.64.05.drv
```
### Additional context

I don't think this is NVIDIA's issue. I need to find a way to fix the missing header files. So I'm not sure who I should notify.

### System metadata

N/A

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440039
