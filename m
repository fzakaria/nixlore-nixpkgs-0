From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sunshine
Date: Tue, 24 Feb 2026 19:24:04 +0000
Message-ID: <493758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493758
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```nix
services.sunshine = { # Server for remote desktop
  enable       = true;
  autoStart    = true;
  capSysAdmin  = true;
  openFirewall = true;
};
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Hydra site is not loading for me

### Relevant log output

```console
error: Cannot build '/nix/store/3iy6nbaq0qmr97fgvphv2blmgcindaqh-sunshine-2025.924.154138.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wqzabzzwkvxkm1h8m4cc0j7ym2cd7amh-sunshine-2025.924.154138
       Last 25 log lines:
       >
       >
       >
       >           --- LOG END ---
       >
       >
       >
       >
       > make[2]: *** [CMakeFiles/boost-populate.dir/build.make:100: boost-populate-prefix/src/boost-populate-stamp/boost-populate-download] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/boost-populate.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
       > 
       > CMake Error at /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1918 (message):
       >   Build step for boost failed: 2
       > Call Stack (most recent call first):
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2145 (cmake_language)
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
       >   cmake/dependencies/Boost_Sunshine.cmake:84 (FetchContent_MakeAvailable)
       >   cmake/dependencies/common.cmake:5 (include)
       >   CMakeLists.txt:57 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/3iy6nbaq0qmr97fgvphv2blmgcindaqh-sunshine-2025.924.154138.drv
error: Cannot build '/nix/store/lq6vaif5b365x39ygvakqpfxkbkfqi1d-ensure-all-wrappers-paths-exist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/73i93hwy374bx4ksgll4ibcf3nkzgjqh-ensure-all-wrappers-paths-exist
error: Cannot build '/nix/store/370h8y3ngdvz4zx9q1fnbn8v0dmc8mmm-hwdb.bin.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1mpqfnwwj9lnc20imngbm3sv9lyzcy21-hwdb.bin
error: Cannot build '/nix/store/z8f7nxvpa7g5xwb6b0rzmf0x9720ss3d-security-wrapper-sunshine-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/giipqa016ywwgx3gs5krd5mq3jd9ycfi-security-wrapper-sunshine-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/xhym0i4fcrk47n7x174w14lf2f01cq0p-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dkmj5ajsp25zg3rwp3ccgppqyfr7af5q-system-path
error: Cannot build '/nix/store/wzd9sacclsg0m8m3518k0yy0lw8f1dwb-udev-rules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bz0ahdpr4hhw11dv4aw2x16vcn60drv6-udev-rules
error: Cannot build '/nix/store/vrbza0p295p2madhgjy6986ip83056r2-nixos-system-homePC-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qk8i8mbv8qkaj1jfzcvi6jxipwr3gjfc-nixos-system-homePC-26.05.20260223.2fc6539
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@devusb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493758
