From: "johanbrk" <johanbrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: j
Date: Tue, 13 Jan 2026 22:11:59 +0000
Message-ID: <479840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479840
X-GitHub-Login: johanbrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Running `nix-shell -p j` is enough to reproduce the issue on my side.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314188650#tabs-summary

### Relevant log output

```console
error: Cannot build '/nix/store/iq6s9ah2bfs3fpphmihxri5zbl778vav-j-9.6.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/pirqrykh2i2n0bqqxg9qmm3qd3gz7ymx-j-9.6.2
       Last 25 log lines:
       >   862 | __EMU_M256_IMPL_M2( __m256d, mul_pd );
       >       | ^~~~~~~~~~~~~~~~~~
       > In file included from ../../../../jsrc/viavx6.c:8:
       > ../../../../jsrc/viavx.h: In function 'icmpeq':
       > ../../../../jsrc/viavx.h:259:17: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
       >   259 | static INLINE I icmpeq(I *x, I *y, I n, __m256i endmask) {
       >       |                 ^~~~~~
       > In file included from ../../../../jsrc/j.h:119,
       >                  from ../../../../jsrc/viavx2.c:6:
       > ../../../../jsrc/avxintrin-emu.h: In function '__emu_mm256_castpd256_pd128':
       > ../../../../jsrc/avxintrin-emu.h:1527:29: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
       >  1527 | static __emu_inline __m128d __emu_mm256_castpd256_pd128(__emu__m256d a) { return ( a.__emu_m128[0] ); }
       >       |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from ../../../../jsrc/viavx1.h:1,
       >                  from ../../../../jsrc/viavx1-2.c:10:
       > ../../../../jsrc/viavx.h: In function 'icmpeq':
       > ../../../../jsrc/viavx.h:259:17: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
       >   259 | static INLINE I icmpeq(I *x, I *y, I n, __m256i endmask) {
       >       |                 ^~~~~~
       > In file included from ../../../../jsrc/viavx1.h:1,
       >                  from ../../../../jsrc/viavx1-4.c:10:
       > ../../../../jsrc/viavx.h: In function 'icmpeq':
       > ../../../../jsrc/viavx.h:259:17: note: the ABI for passing parameters with 32-byte alignment has changed in GCC 4.6
       >   259 | static INLINE I icmpeq(I *x, I *y, I n, __m256i endmask) {
```

### Additional context

I also tested the package by loading a vm with the latest nixos-unstable iso, updating the channels, and then running `nix-shell -p j`. The same build failure was observed. I don't know much about C, but according to the compiler messages it seems to be an issue with the code and with recent changes in the latest gcc compiler.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

@7c6f434c 
@Synthetica9 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479840
