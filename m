From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich
Date: Tue, 07 Oct 2025 20:07:55 +0000
Message-ID: <449630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449630
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Enable Immich: `services.immich.enable = true;`.
2. Build your configuration.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Hydra search gives 500 timeout errors

### Relevant log output
```console
error: builder for '/nix/store/1algv8wr7ck6lfxzpv95ixrygsc3pg8c-mxnet-1.9.1.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found OpenMP_C: -fopenmp (found version "4.5")
       > -- Found OpenMP_CXX: -fopenmp (found version "4.5")
       > -- Found OpenMP: TRUE (found version "4.5")
       > -- Found OpenBLAS libraries: /nix/store/r5q7fl1bx3n2yph9n0yxrgnxqg6spzac-openblas-0.3.30/lib/libopenblas.so
       > -- Found OpenBLAS include: /nix/store/9fmqc72racfzk4ay807iaakg3ahpc4a4-openblas-0.3.30-dev/include
       > -- Found OpenCV: / (found version "4.12.0") found components: core highgui imgproc imgcodecs
       > -- OpenCV 4.12.0 found (/nix/store/7gdfa67xsagfz46dabr2arv9x0m2vdwm-opencv-4.12.0/lib/cmake/opencv4)
       > --  OpenCV_LIBS=opencv_core;opencv_highgui;opencv_imgproc;opencv_imgcodecs
       > USE_LAPACK is ON
       > CMake Warning at 3rdparty/googletest/googletest/CMakeLists.txt:47 (project):
       >   VERSION keyword not followed by a value or was followed by a value that
       >   expanded to nothing.
       >
       >
       > CMake Error at 3rdparty/googletest/googletest/CMakeLists.txt:49 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/1algv8wr7ck6lfxzpv95ixrygsc3pg8c-mxnet-1.9.1.drv
error: 1 dependencies of derivation '/nix/store/3f0k8aaahz3mkp9jxz789c45a5a99hwd-python3.13-mxnet-1.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mm8fi5zqnh4gg06lc1sq5pvjwlf8kasr-immich-machine-learning-2.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6gjwb853flh2f9nkg69lih7ard589j5f-unit-immich-machine-learning.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aqffhky8gzchg6yk00wcclvhszg2z2fi-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izxfx1f6xrf0z7r2nl5lan61a3zf9h2a-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f9jcag4ccf43igwxps5l1kakvpn7y03g-nixos-system-immich-25.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zng96g425mw0pkrdlkdc1k6skdi7zdil-X-Restart-Triggers-container-immich.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r3nl7rjrb30vxv1ylppcf0h6cjmxmpp7-etc-nixos-containers-immich.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k662d8jpj3c51jnnk56pjbq471vxvam6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rbfvp5qrg7jwiiscym4skp9mwpsn3km5-nixos-system-raime-25.11.20251006.8913c16.drv' failed to build
```
### Additional context

Commit 7df7ff7d8e00218376575f0acdcc5d66741351ee of nixpkgs works, but it's for an older version of immich.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @titaniumtown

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449630
