From: "Cully-Curwen" <Cully-Curwen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qgroundcontrol
Date: Thu, 29 Oct 2026 17:15:44 +0000
Message-ID: <580600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580600
X-GitHub-Login: Cully-Curwen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. On nixos-unstable at 31ecbaca1bde (x86_64-linux), run `nix-build '<nixpkgs>' -A qgroundcontrol`
   (or enable `programs.qgroundcontrol.enable = true;` and run `nixos-rebuild build`).
2. The build fails while compiling `src/QtLocationPlugin/QGCTileCacheWorker.cpp`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.qgroundcontrol.x86_64-linux

### Relevant log output
```console
/build/source/src/QtLocationPlugin/QGCTileCacheWorker.cpp: In member function 'void QGCCacheWorker::_createTileSet(QGCMapTask*)':
/build/source/src/QtLocationPlugin/QGCTileCacheWorker.cpp:486:17: error: variable 'actual_count' set but not used [-Werror=unused-but-set-variable=]
  486 |         quint32 actual_count = 0;
      |                 ^~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make: *** [Makefile:93008: QGCTileCacheWorker.o] Error 1
```
### Additional context

Last successful Hydra build was 2026-09-11 (https://hydra.nixos.org/build/345201069);
it has failed since 2026-09-28, which lines up with the stdenv move to GCC 16.

Upstream's `QGCCommon.pri` adds `-Werror` to `QMAKE_CXXFLAGS_WARN_ON` for linux-g++,
so GCC 16's new `-Wunused-but-set-variable` diagnostic in `QGCTileCacheWorker.cpp`
becomes a hard error.

Stripping `-Werror` in `postPatch` lets the full package build successfully
on 31ecbaca1bde:
```nix
postPatch = ''
  substituteInPlace QGCCommon.pri --replace-fail "-Werror " ""
'';

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11pre1080855.7a0f122f5090`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/pjg3x73m2za3grwx39nycig0fv50zmr7-nixos/nixos`

### Notify maintainers

@lopsided98 @pandapip1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580600
