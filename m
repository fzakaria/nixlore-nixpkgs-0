From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.parallel-n64
Date: Wed, 31 Dec 2025 10:04:46 +0000
Message-ID: <475542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475542
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

  hydra search doesn't work for me. 500

### Relevant log output

```console
from mupen64plus-core/src/r4300/cached_interp.c:37:
mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h:1653:20: note: previous definition of 'fsqrt' with type 'void(void)'
 1653 | static INLINE void fsqrt(void)
      |                    ^~~~~
gcc  -DARCH_MIN_SSE2 -DHAVE_RICE -DHAVE_GLN64 -DHAVE_GLIDE64 -DHAVE_THR_AL  -DHAVE_PARALLEL -DHAVE_PARALLEL_RSP -DPARALLEL_INTEGRATION -I./mupen64plus-rsp-paraLL>
gcc  -DARCH_MIN_SSE2 -DHAVE_RICE -DHAVE_GLN64 -DHAVE_GLIDE64 -DHAVE_THR_AL  -DHAVE_PARALLEL -DHAVE_PARALLEL_RSP -DPARALLEL_INTEGRATION -I./mupen64plus-rsp-paraLL>
gcc  -DARCH_MIN_SSE2 -DHAVE_RICE -DHAVE_GLN64 -DHAVE_GLIDE64 -DHAVE_THR_AL  -DHAVE_PARALLEL -DHAVE_PARALLEL_RSP -DPARALLEL_INTEGRATION -I./mupen64plus-rsp-paraLL>
In file included from mupen64plus-core/src/r4300/fpu.h:25,
                 from mupen64plus-core/src/r4300/mips_instructions.def:50,
                 from mupen64plus-core/src/r4300/pure_interp.c:179:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/mathcalls-narrow.h:36:20: error: conflicting types for 'fsqrt'; have 'float(double)'
   36 | __MATHCALL_NARROW (__MATHCALL_NAME (sqrt), __MATHCALL_REDIR_NAME2 (sqrt), 1);
      |                    ^~~~~~~~~~~~~~~
In file included from mupen64plus-core/src/r4300/recomp.h:49,
                 from mupen64plus-core/src/r4300/cached_interp.h:30,
                 from mupen64plus-core/src/r4300/pure_interp.c:37:
mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h:1653:20: note: previous definition of 'fsqrt' with type 'void(void)'
 1653 | static INLINE void fsqrt(void)
      |                    ^~~~~
make: *** [Makefile:1069: mupen64plus-core/src/r4300/cached_interp.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:1069: mupen64plus-core/src/r4300/pure_interp.o] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`



### Notify maintainers

@aanderse @edwtjo @hrdinka @thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475542
