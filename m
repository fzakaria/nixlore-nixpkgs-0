From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-full-7.1.1 (regression on nixos-unstable)
Date: Mon, 02 Feb 2026 12:55:18 +0000
Message-ID: <486277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486277
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/62c8382960464ceb98ea593cb8321a2cf8f9e3e5#ffmpeg-full`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
HOSTCC  libavcodec/qdm2_tablegen.o
CC   libavcodec/qdmc.o
CC    libavcodec/qdrw.o
In file included from libavcodec/tableprint_vlc.h:40,
                 from libavcodec/qdm2_tablegen.c:24:
libavcodec/vlc.c: In function 'ff_vlc_init_multi_from_lengths':
libavcodec/vlc.c:530:20: error: implicit declaration of function 'av_malloc'; did you mean 'av_mallocz'? [-Wimplicit-function-declaration]
  530 |     multi->table = av_malloc(sizeof(*multi->table) << nb_bits);
      |                    ^~~~~~~~~
      |                    av_mallocz
libavcodec/vlc.c:530:18: warning: assignment to 'VLC_MULTI_ELEM *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
  530 |     multi->table = av_malloc(sizeof(*multi->table) << nb_bits);
      |                  ^
In file included from libavcodec/qdm2_tablegen.c:26:
libavcodec/qdm2_tablegen.h: In function 'build_vlc':
libavcodec/qdm2_tablegen.h:120:30: warning: pointer targets in passing argument 4 of 'ff_vlc_init_from_lengths' differ in signedness [-Wpointer-sign]
  120 |                              &tab[0][1], 2, &tab[0][0], 2, 1,
      |                              ^~~~~~~~~~
      |                              |
      |                              const uint8_t * {aka const unsigned char *}
libavcodec/vlc.c:307:44: note: expected 'const int8_t *' {aka 'const signed char *'} but argument is of type 'const uint8_t *' {aka 'const unsigned char *'}
  307 |                              const int8_t *lens, int lens_wrap,
      |                              ~~~~~~~~~~~~~~^~~~
make: *** [ffbuild/common.mak:201: libavcodec/qdm2_tablegen.o] Error 1
make: *** Waiting for unfinished jobs....
```
### Additional context

This is a regression of `#392771,` which was previously fixed by `#392810.`
The root cause is the same: `libavcodec/vlc.c` uses `av_malloc()` without including `libavutil/mem.h.` This manifests during the `HOSTCC` tablegen compilation step (specifically `qdm2_tablegen.o` ), where the tablegen source includes `vlc.c` directly.
Note: Hydra on nixpkgs/trunk has already moved to `ffmpeg-full-8.0.1` which builds fine `(https://hydra.nixos.org/job/nixpkgs/trunk/ffmpeg-full.x86_64-linux` ). However, this fix has not yet propagated to `nixos-unstable,` so users tracking `nixos-unstable` are currently unable to build any system configuration that depends on `ffmpeg-full.`
This also breaks handbrake (which depends on `ffmpeg-full` ) and cascades through `home-manager-path,` `man-paths,` `home-manager-generation,` `user-environment,` etc, and ultimately the full system build.
Last known good nixpkgs input:
`github:nixos/nixpkgs/88d3861acdd3d2f0e361767018218e51810df8a1` (2026-01-21)
First known bad nixpkgs input:
`github:nixos/nixpkgs/62c8382960464ceb98ea593cb8321a2cf8f9e3e5` (2026-01-30)

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

@jopejoe1 @Atemu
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
GitHub: https://github.com/NixOS/nixpkgs/issues/486277
