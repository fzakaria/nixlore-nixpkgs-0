From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [tracking] Superfluous definition of CMAKE_BUILD_TYPE
Date: Sun, 20 Jul 2025 21:24:26 +0000
Message-ID: <427019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427019
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The Problem

The cmake setup hook prepends `CMAKE_BUILD_TYPE=Release`:
https://github.com/NixOS/nixpkgs/blob/f7f17d911b18c58bf3261a88227382621eab1d5f/pkgs/by-name/cm/cmake/setup-hook.sh#L108-L109

If packages want to build something other than release builds, they need to set `cmakeBuildType` [as done by a few packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20cmakeBuildType&type=code).

Currently, [many packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+CMAKE_BUILD_TYPE+path%3Apkgs+lang%3Anix&type=code) set `CMAKE_BUILD_TYPE` explicitly. In cases where this is set to `Release`, it just does nothing. In cases where this is set to anything but `Release`, it is wrong and doesn't work.

These should probably be cleaned up, either by removing (explicit `Release`) or converting to `cmakeBuildType`.

That said: The first step should probably documenting this cmake hook behavior. It [should be here](https://github.com/NixOS/nixpkgs/blob/2a1c8def24b3f5f8b77fd7b7bbafb961f7643138/doc/hooks/cmake.section.md#variables-controlling-cmake-cmake-variables-controlling), but it is not. I can open the doc PR tomorrow.

cc @emilazy who had voiced opinions about that cmake hook in the past.

## List of packages explicitly setting `CMAKE_BUILD_TYPE`

This was a naive grep (`rg CMAKE_BUILD_TYPE pkgs --files-with-matches | grep *.nix`), it might not be 100% accurate.

- [ ] pkgs/applications/misc/opentrack/default.nix
- [ ] pkgs/by-name/ac/ac-library/package.nix
- [ ] pkgs/by-name/ae/aeron-cpp/package.nix
- [x] pkgs/by-name/ap/apache-orc/package.nix
- [ ] pkgs/by-name/ba/badvpn/package.nix
- [x] pkgs/by-name/bo/bolt-launcher/package.nix
- [ ] pkgs/by-name/ca/capnproto/package.nix
- [x] pkgs/by-name/cl/cling/package.nix
- [ ] pkgs/by-name/cp/cpr/package.nix
- [x] pkgs/by-name/et/etlegacy-unwrapped/package.nix
- [x] pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
- [x] pkgs/by-name/fe/fex/package.nix
- [ ] pkgs/by-name/fi/fire/package.nix
- [ ] pkgs/by-name/li/libjson-rpc-cpp/package.nix
- [ ] pkgs/by-name/li/linux-wallpaperengine/package.nix
- [x] pkgs/by-name/me/melodeon/package.nix
- [x] pkgs/by-name/or/orthanc/package.nix
- [ ] pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
- [ ] pkgs/by-name/re/retrofe/package.nix
- [x] pkgs/by-name/rs/rssguard/package.nix
- [ ] pkgs/by-name/sh/shader-slang/package.nix
- [ ] pkgs/by-name/un/unnamed-sdvx-clone/package.nix
- [x] pkgs/by-name/va/vanillatd/package.nix
- [x] pkgs/by-name/wt/wtf/package.nix
- [x] pkgs/by-name/xl/xlink/package.nix
- [ ] pkgs/by-name/zl/zluda/package.nix
- [ ] pkgs/development/compilers/jetbrains-jdk/jcef.nix
- [ ] pkgs/development/compilers/llvm/common/llvm/default.nix
- [x] pkgs/development/libraries/ipu6-camera-hal/default.nix
- [ ] pkgs/development/rocm-modules/6/aotriton/default.nix
- [ ] pkgs/development/rocm-modules/6/clr/default.nix
- [ ] pkgs/development/rocm-modules/6/composable_kernel/base.nix
- [ ] pkgs/development/rocm-modules/6/hipblas/default.nix
- [ ] pkgs/development/rocm-modules/6/hipblaslt/default.nix
- [x] pkgs/development/rocm-modules/6/hipcc/default.nix
- [ ] pkgs/development/rocm-modules/6/llvm/default.nix
- [x] pkgs/development/rocm-modules/6/miopen/default.nix
- [x] pkgs/development/rocm-modules/6/rccl/default.nix
- [ ] pkgs/development/rocm-modules/6/rocblas/default.nix
- [ ] pkgs/development/rocm-modules/6/rocm-comgr/default.nix
- [ ] pkgs/development/rocm-modules/6/rocmlir/default.nix
- [ ] pkgs/development/rocm-modules/6/rocprim/default.nix
- [ ] pkgs/development/rocm-modules/6/rocsolver/default.nix
- [ ] pkgs/development/rocm-modules/6/rocsparse/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427019
