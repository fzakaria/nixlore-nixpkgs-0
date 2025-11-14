From: "railwhale" <railwhale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mplayer
Date: Fri, 14 Nov 2025 08:20:25 +0000
Message-ID: <461499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461499
X-GitHub-Login: railwhale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- in a checkout of nixpkgs, run `nix build .#mplayer`
- build fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312819323

### Relevant log output

```console
error: Cannot build '/nix/store/pw8qd2hwqs9ilvj6zv3bzvfd52hf2m5z-mplayer-1.5-unstable-2024-12-21.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wamv1ypzkkvlsm4lwffx7nrr0hhzs431-mplayer-1.5-unstable-2024-12-21
       Last 25 log lines:
       >  1593 |                 snprintf(fractions_text, sizeof(fractions_text), ".%02d",
       >       |                                                                        ^
       > In function 'snprintf',
       >     inlined from 'update_osd_msg' at mplayer.c:1593:17,
       >     inlined from 'update_osd_msg' at mplayer.c:1552:13:
       > /nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output between 4 and 5 bytes into a destination of size 4
       >    68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    69 |                                    __glibc_objsize (__s), __fmt,
       >       |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    70 |                                    __va_arg_pack ());
       >       |                                    ~~~~~~~~~~~~~~~~~
       > mplayer.c: In function 'update_osd_msg':
       > mplayer.c:1630:13: warning: '__builtin_strncpy' output may be truncated copying 63 bytes from a string of length 127 [-Wstringop-truncation]
       >  1630 |             strncpy(osd_text, osd_text_timer, 63);
       >       |             ^
       > In function 'glSetupYUVFragprog',
       >     inlined from 'glSetupYUVConversion' at libvo/gl_common.c:1816:7:
       > libvo/gl_common.c:1580:7: warning: 'conv_texs[0]' may be used uninitialized [-Wmaybe-uninitialized]
       >  1580 |       snprintf(prog_pos, prog_remain, yuv_lookup3d_prog_template, conv_texs[0]);
       >       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > libvo/gl_common.c: In function 'glSetupYUVConversion':
       > libvo/gl_common.c:1498:8: note: 'conv_texs[0]' was declared here
       >  1498 |   char conv_texs[1];
       >       |        ^~~~~~~~~
       For full logs, run:
         nix log /nix/store/pw8qd2hwqs9ilvj6zv3bzvfd52hf2m5z-mplayer-1.5-unstable-2024-12-21.drv
```

### Additional context

I encountered this when building `hollywood`.

Weirdly, when I run `nix build nixpkgs#mplayer`, it builds successfully with the path `/nix/store/rw3ia6xndslaffhl82yg710hrzp92axz-mplayer-1.5-unstable-2024-12-21`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251106.80cb2db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k8cz2ajlmz1l8sfi33ba2m81fl6ry03f-source`

### Notify maintainers
@7c6f434c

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461499
