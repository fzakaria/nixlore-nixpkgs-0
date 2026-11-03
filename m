From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: webkitgtk (with enableExperimental = true) / dorion
Date: Tue, 03 Nov 2026 17:57:05 +0000
Message-ID: <582767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582767
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `webkitgtk_4_1` with `enableExperimental = true` (or build `dorion`, which overrides `webkitgtk_4_1` with `enableExperimental = true`):
```bash
nix build nixpkgs#dorion
# or directly:
nix-build -E 'with import <nixpkgs> {}; webkitgtk_4_1.override { enableExperimental = true; }'
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/dorion.x86_64-linux

### Relevant log output
```console
-- Checking for modules 'wayland-client;wayland-server;wayland-egl'
--   Found wayland-client, version 1.26.0
--   Found wayland-server, version 1.26.0
--   Found wayland-egl, version 18.1.0
-- Found Wayland: wayland-server;m;wayland-egl;wayland-client;m (Required is at least version "1.20")
-- Checking for module 'wayland-protocols'
--   Found wayland-protocols, version 1.49
-- Found JPEGXL: /nix/store/wll66p4s5p3b5nss5mnji3ck8kz05id6-libjxl-0.12.0/lib/libjxl.so (found suitable version "0.12.0", minimum required is "0.7.0")
-- Found Hyphen: /nix/store/nf1g851v1qgg2sjcn19ygikqn3kmxcr5-hyphen-2.8.9/lib/libhyphen.so
-- Could NOT find volk (missing: volk_DIR)
CMake Error at Source/cmake/OptionsGTK.cmake:396 (message):
  Volk is required for USE_VULKAN
Call Stack (most recent call first):
  Source/cmake/WebKitCommon.cmake:329 (include)
  CMakeLists.txt:22 (include)


-- Configuring incomplete, errors occurred!
```
### Additional context

Since `webkitgtk` was updated to `2.54.1`, enabling `ENABLE_EXPERIMENTAL_FEATURES=ON` (via `enableExperimental = true` in `pkgs/development/libraries/webkitgtk/default.nix`) also enables `USE_VULKAN` in `Source/cmake/OptionsGTK.cmake`, which requires `volk` (`find_package(volk CONFIG)`).

Adding `vulkan-volk` and `vulkan-headers` to `buildInputs` under `lib.optionals enableExperimental` (or passing `-DUSE_VULKAN=OFF` to `cmakeFlags`) in `pkgs/development/libraries/webkitgtk/default.nix` fixes the build.

Related to #579628 (since `dorion` 6.13.2 currently relies on `webkitgtk_4_1.override { enableExperimental = true; }`).

### System metadata

~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze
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
GitHub: https://github.com/NixOS/nixpkgs/issues/582767
