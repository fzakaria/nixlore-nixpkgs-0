From: "dragonfleas" <dragonfleas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pamixer
Date: Wed, 08 Oct 2025 04:23:48 +0000
Message-ID: <449766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449766
X-GitHub-Login: dragonfleas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Use pamixer as a dependency on a flake based system and run `sudo nixos-rebuild switch --flake <flake-name>`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289992914

### Relevant log output
```console
error: builder for '/nix/store/ihf7w53c991hlp434a8klr2aw1xr1cqx-pamixer-1.6.drv' failed with exit code 1;
       last 25 log lines:
       > Version: 1.9.0
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: pamixer
       > Project version: 1.6
       > C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
       > C++ linker for the host machine: g++ ld.bfd 2.44
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Configuring config.hh using configuration
       > Found pkg-config: YES (/nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency libpulse found: YES 17.0
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cxxopts found: NO
       >
       > meson.build:17:10: ERROR: Dependency lookup for cxxopts with method 'pkgconfig' failed: Could not generate cflags for cxxopts:
       > Package icu-cu was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `icu-cu.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'icu-cu', required by 'cxxopts', not found
       >
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run:
         nix log /nix/store/ihf7w53c991hlp434a8klr2aw1xr1cqx-pamixer-1.6.drv
error: 1 dependencies of derivation '/nix/store/iakvscrf2z5z1b1qibp4glsw400m0ls5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3i6ygrx2cgl4s6sckpys1igc08kn0frg-nixos-system-default-25.11.20251006.8913c16.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250928.e9f00bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449766
