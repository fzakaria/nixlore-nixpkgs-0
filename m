From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: espeak-ng
Date: Wed, 24 Sep 2025 18:19:37 +0000
Message-ID: <445853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445853
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build .#pkgsCross.aarch64-multiplatform.espeak-ng`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Last 25 log lines:
       >       |                                   ~~~~~~~~~~~~~~~~~
       > /build/source/src/libespeak-ng/compiledata.c: In function 'espeak_ng_CompilePhonemeDataPath':
       > /build/source/src/libespeak-ng/compiledata.c:2276:42: warning: '%s' directive writing up to 255 bytes into a region of size between 80 and 279 [-Wformat-overflow=]
       >  2276 |                         sprintf(buf, "%s/%s", ctx->phsrc, ctx->item_string);
       >       |                                          ^~
       > In function 'sprintf',
       >     inlined from 'CompilePhonemeFiles' at /build/source/src/libespeak-ng/compiledata.c:2276:4,
       >     inlined from 'espeak_ng_CompilePhonemeDataPath' at /build/source/src/libespeak-ng/compiledata.c:2443:2:
       > /nix/store/p7yvkb6bcn5p0nxyscaq9b0899szkazk-aarch64-unknown-linux-gnu-gcc-14.3.0/aarch64-unknown-linux-gnu/sys-include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output between 2 and 456 bytes into a destination of size 280
       >    30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    31 |                                   __glibc_objsize (__s), __fmt,
       >       |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    32 |                                   __va_arg_pack ());
       >       |                                   ~~~~~~~~~~~~~~~~~
       > [47/175] Building C object src/libespeak-ng/CMakeFiles/espeak-ng.dir/dictionary.c.o
       > [48/175] Linking CXX shared library src/libespeak-ng/libespeak-ng.so.1.52.0
       > [49/175] Creating library symlink src/libespeak-ng/libespeak-ng.so.1 src/libespeak-ng/libespeak-ng.so
       > [50/175] Linking C executable src/espeak-ng
       > [51/175] Compile intonations
       > FAILED: [code=2] espeak-ng-data/intonations /build/source/build/espeak-ng-data/intonations
       > cd /build/source/phsource && /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/bin/cmake -E env ESPEAK_DATA_PATH=/build/source/build /build/source/build/src/espeak-ng --compile-intonations
       > /build/source/build/src/espeak-ng: line 1: syntax error: unexpected ")"
       > [52/175] Link espeak-ng to compat names
       > ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250921.554be64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers


@aske 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/445853
