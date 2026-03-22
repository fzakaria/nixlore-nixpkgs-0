From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: serious-sam-classic-vulkan
Date: Sun, 22 Mar 2026 07:51:14 +0000
Message-ID: <502135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502135
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Run nix build nixpkgs#serious-sam-classic-vulkan
2. Get build error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.serious-sam-classic-vulkan.x86_64-linux

### Relevant log output
```console
2 	Build of /nix/store/nxik7ca9w0i7ymkr7a29q3ajhma1zcg9-serious-sam-classic-vulkan-1.10.7 	3m 46s 	elated-minsky 	Failed (log, raw, tail)
1 	Build of /nix/store/nxik7ca9w0i7ymkr7a29q3ajhma1zcg9-serious-sam-classic-vulkan-1.10.7 	n/a 	n/a 	Cached failure (propagated from build 324165752) 

In file included from /nix/store/ky8rr6hskbg7z5c527dz686mvsx9vwm7-vulkan-headers-1.4.328.0/include/vulkan/vulkan.h:52:10:
fatal error: xcb/xcb.h: No such file or directory
   52 | #include <xcb/xcb.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [SamTSE/Sources/CMakeFiles/EngineMP.dir/build.make:1256: SamTSE/Sources/CMakeFiles/EngineMP.dir/Engine/Graphics/Adapter.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:784: SamTSE/Sources/CMakeFiles/EngineMP.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

Regression of #442359. The package fails to build because vulkan-headers now requires xcb/xcb.h, but xorg.libxcb is missing from buildInputs. This was previously closed as "user error" in September 2025, but is now reproducible on clean builds with vulkan-headers-1.4.328.0. Adding xorg.libxcb to buildInputs fixes the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.17, NixOS, 25.11 (Xantusia), 25.11.7849.812b3986fd15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9qa4c94rswp05pi33cw8djmr481xfmsb-source`

### Notify maintainers

@l0b0

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502135
