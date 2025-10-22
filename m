From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.kernels.linux_zen
Date: Wed, 22 Oct 2025 21:32:13 +0000
Message-ID: <454683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454683
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Hydra failed to build causing nixos-rebuild to try to build locally on my machine. I let my laptop run for an hour building but I can't leave it running long enough to see any failure locally. 
`nix build nixpkgs#linuxKernel.kernels.linux_zen` should repro

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310311994

### Relevant log output

```console
CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn32/dcn32_dio_link_encoder.o
  CC [M]  drivers/gpu/drm/nouveau/dispnv50/core507d.o
/build/ccnD4Rq1.s: Assembler messages:
/build/ccnD4Rq1.s: Fatal error: can't write 3904 bytes to section .debug_str of drivers/gpu/drm/nouveau/dispnv04/dac.o: 'No space left on device'
/build/ccnD4Rq1.s: Fatal error: drivers/gpu/drm/nouveau/dispnv04/dac.o: No such file or directory
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv04/dac.o] Error 1
make[6]: *** Waiting for unfinished jobs....
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn32/dcn32_dio_stream_encoder.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn35/dcn35_dio_link_encoder.o
  CC [M]  drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn35/dcn35_dio_stream_encoder.o
../drivers/gpu/drm/amd/amdgpu/../display/dc/hubp/dcn401/dcn401_hubp.c:1056:1: fatal error: error writing to /build/ccVXAJ5M.s: No space left on device
 1056 | }
      | ^
compilation terminated.
../drivers/gpu/drm/nouveau/dispnv04/dfp.c:724:1: fatal error: error writing to /build/ccMTQtGQ.s: No space left on device
  724 | }
      | ^
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/hubp/dcn401/dcn401_hubp.o] Error 1
make[6]: *** Waiting for unfinished jobs....
../drivers/gpu/drm/nouveau/dispnv04/overlay.c:519:1: fatal error: error writing to /build/cchYBdWX.s: No space left on device
  519 | }
      | ^
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv04/dfp.o] Error 1
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv04/overlay.o] Error 1
../drivers/gpu/drm/nouveau/dispnv04/tvmodesnv17.c:590:1: fatal error: error writing to /build/cc4YLJFs.s: No space left on device
  590 | }
      | ^
../drivers/gpu/drm/nouveau/dispnv04/tvnv04.c:254:1: fatal error: error writing to /build/ccX0jB9U.s: No space left on device
  254 | }
      | ^
compilation terminated.
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv04/tvnv04.o] Error 1
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv04/tvmodesnv17.o] Error 1
../drivers/gpu/drm/nouveau/dispnv50/lut.c:79:1: fatal error: error writing to /build/ccAzHJQz.s: No space left on device
   79 | }
      | ^
compilation terminated.
../drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn20/dcn20_link_encoder.c:502:1: fatal error: error writing to /build/ccH70rFh.s: No space left on device
  502 | }
      | ^
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/nouveau/dispnv50/lut.o] Error 1
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn20/dcn20_link_encoder.o] Error 1
../drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn30/dcn30_dio_link_encoder.c:257:1: fatal error: error writing to /build/ccc1VRSP.s: No space left on device
  257 | }
      | ^
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn30/dcn30_dio_link_encoder.o] Error 1
../drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn20/dcn20_stream_encoder.c:660:1: fatal error: error writing to /build/ccehvq7Z.s: Success
  660 | }
      | ^
compilation terminated.
../drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn10/dcn10_link_encoder.c:1474:1: fatal error: error writing to /build/ccGWKEcj.s: Success
 1474 | }
      | ^
compilation terminated.
../drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn10/dcn10_stream_encoder.c:1626:1: fatal error: error writing to /build/ccvFQxKw.s: Success
 1626 | }
      | ^
compilation terminated.
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn20/dcn20_stream_encoder.o] Error 1
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn10/dcn10_stream_encoder.o] Error 1
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/amd/amdgpu/../display/dc/dio/dcn10/dcn10_link_encoder.o] Error 1
make[5]: *** [../scripts/Makefile.build:556: drivers/gpu/drm/amd/amdgpu] Error 2
make[5]: *** Waiting for unfinished jobs....
make[5]: *** [../scripts/Makefile.build:556: drivers/gpu/drm/nouveau] Error 2
make[4]: *** [../scripts/Makefile.build:556: drivers/gpu/drm] Error 2
make[3]: *** [../scripts/Makefile.build:556: drivers/gpu] Error 2
make[2]: *** [../scripts/Makefile.build:556: drivers] Error 2
make[1]: *** [/build/source/Makefile:2009: .] Error 2
make: *** [/build/source/Makefile:248: __sub-make] Error 2
```

### Additional context

Hydra build looks to be running out of space but I'm not sure if this is a regular thing that happens. I'm not too familiar with hydra, I only noticed the failure because it caused my flake to compile locally after updating. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20251013.c12c63c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/b1hmqq7kiy26q08663w45mm6wlrx1nn1-source`

### Notify maintainers

@thiagokokada @jerrysm64 @AxerTheAxe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454683
