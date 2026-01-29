From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] linuxPackages.*: Drop unneeded NIX_CFLAGS_COMPILE usage
Date: Thu, 29 Jan 2026 01:29:31 +0000
Message-ID: <484933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484933
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to #484935, the `NIX_CFLAGS_COMPILE` affordance in Nixpkgs does not work when combined with `kernelModuleMakeFlags`.

See: https://github.com/NixOS/nixpkgs/blame/f86e9fe549f551d6bb738a1d01efa7d61b2da3e7/pkgs/os-specific/linux/kernel/common-flags.nix#L10-L11

The `CC` variable ends-up clobbered with the unwrapped compiler, and the `NIX_CFLAGS_COMPILE` magic happens entirely in the wrapper.

Thankfully(?) this broke nothing(?), since apparently(?) all the modules using both `kernelModuleMakeFlags` and `NIX_CFLAGS_COMPILE` appears to be vestigial in all cases.

All cases but one are trivially shown to not be needed. Putting nonsense in `NIX_CFLAGS_COMPILE` leads to successful builds.

The `nvidia_*_open` situation is a tad different. There is still the `CXX` compiler that ends-up resolving to the *wrapped* variant. In turn, this means that ***the C++ compiler and C compiler invocations may use different flags***. Whether or not the flag (`-fno-stack-protector`) really is needed, having different flags is not good.

I believe the flag is not needed, as going back to its introduction in 2023 shows that removing it makes the build fail. Here, removing it and building it (via cross `pkgsCross.aarch64-multiplatform.linuxPackages.nvidia_x11_stable_open`) is still successful.

 - cc @NickCao for the NVIDIA driver
 - cc @bjornfor for lttng
 - cc @Lassulus for rtl8814au
 - cc @PuercoPop for digimend

> **NOTE**: Let's not discuss the underlying bug here. We're kinda lucky and can take this opportunity to drop those proven-vestigial `CFLAGS`.

Candidates for (non(?))-breakage were found using:
```
 $ grep -l 'NIX_CFLAGS_COMPILE' $(grep -RIil 'kernelModuleMakeFlags' *)
```
## Things done

- Built on platform:
  - [x] x86_64-linux
    - [x] cross aarch64-linux for `nvidia_open`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484933
base-commit: 442734725e5c25b9fd2df34ea9337da366ef1ad0
