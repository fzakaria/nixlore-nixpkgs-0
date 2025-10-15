From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: olive-editor
Date: Wed, 15 Oct 2025 07:33:43 +0000
Message-ID: <452183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452183
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated and rebuilt my system.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/310067751

### Relevant log output

```console
error: Cannot build '/nix/store/agrjbsihadkngj2w9qnixr8dml0ri96y-openimageio-2.4.15.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2w4d852qmzb5vv3f3rqm34nmv2zahi3w-openimageio-2.4.15.0
         /nix/store/3sxp1wap9ysznfp266qg7256i2izjw3k-openimageio-2.4.15.0-doc
         /nix/store/jdhv6lq1cy8kfnpz3f9mmxpd7a0wg9lg-openimageio-2.4.15.0-bin
         /nix/store/vfs9snal4i5zga7l79fwi1mkflf11qxv-openimageio-2.4.15.0-dev
       Last 25 log lines:
       >   src/cmake/externalpackages.cmake:325 (find_package)
       >   src/cmake/externalpackages.cmake:354 (find_or_download_fmt)
       >   CMakeLists.txt:166 (include)
       >
       > 
       > -- Found fmt  
       > -- Found Robinmap  
       > CMake Warning at src/dicom.imageio/CMakeLists.txt:11 (message):
       >   DICOM plugin will not be built, no DCMTK
       >
       > 
       > -- FFmpeg not found: ffmpeg plugin will not be built
       > CMake Warning at src/jpeg2000.imageio/CMakeLists.txt:11 (message):
       >   Jpeg-2000 plugin will not be built
       >
       > 
       > CMake Warning at src/raw.imageio/CMakeLists.txt:11 (message):
       >   Raw plugin will not be built
       >
       > 
       > --
       >
       >    WARNING: Qt or OpenGL not found -- 'iv' will not be built!
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/agrjbsihadkngj2w9qnixr8dml0ri96y-openimageio-2.4.15.0.drv
error: Cannot build '/nix/store/is4rd72am0ghrqzcnayc1cfilig1kynw-olive-editor-unstable-2023-06-12.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0m47n04x7f5a6ir0024f68b2ynysw6c0-olive-editor-unstable-2023-06-12
error: Cannot build '/nix/store/fgbymy0zd8j3w21snhxpj697l43i89pv-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hp11qha4s8m9z50xxdlpgzf9dgg3sy39-system-path
error: Cannot build '/nix/store/7zlgrxbmig67sx9jzjj2l7jhrj4sg7f5-nixos-system-nixos-25.11.20251012.cf3f5c4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5889gcxdg701rasvfkjjqajp1gj95wv9-nixos-system-nixos-25.11.20251012.cf3f5c4
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

$ nix log /nix/store/agrjbsihadkngj2w9qnixr8dml0ri96y-openimageio-2.4.15.0.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qnyph91gr3s87lmsvg88xizc1h2l99si-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUI>
-- The CXX compiler identification is GNU 14.3.0
-- The C compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Configuring OpenImageIO 2.4.15.0
-- CMake 4.1.1
-- CMake system           = Linux-6.12.49
-- CMake system name      = Linux
-- Project source dir     = /build/source
-- Project build dir      = /build/source/build
-- Project install prefix = /nix/store/2w4d852qmzb5vv3f3rqm34nmv2zahi3w-openimageio-2.4.15.0
-- Configuration types    = 
-- Build type             = Release
-- Supported release      = ON
-- CMAKE_UNITY_BUILD_MODE = 
-- CMAKE_UNITY_BUILD_BATCH_SIZE = 
-- Setting Namespace to: OpenImageIO_v2_4
-- CMAKE_CXX_COMPILER     = /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++
-- CMAKE_CXX_COMPILER_ID  = GNU
-- Building with C++17, downstream minimum C++14
-- Compiler supports std::filesystem
-- clang-format not found.
-- 
-- * Checking for dependencies...
-- *   - Missing a dependency 'Package'?
-- *     Try cmake -DPackage_ROOT=path or set environment var Package_ROOT=path
-- *     For many dependencies, we supply src/build-scripts/build_Package.bash
-- *   - To exclude an optional dependency (even if found),
-- *     -DUSE_Package=OFF or set environment var USE_Package=OFF 
-- 
-- Boost_COMPONENTS = thread
CMake Warning (dev) at src/cmake/checked_find_package.cmake:127 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

Call Stack (most recent call first):
  src/cmake/externalpackages.cmake:68 (checked_find_package)
  CMakeLists.txt:166 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost 108700 
-- Found ZLIB 1.3.1 
-- Found TIFF 4.7.1 
-- Found OpenEXR 3.3.5 
CMake Warning (dev) at /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:430 (message):
  The package name passed to find_package_handle_standard_args() (JPEG) does
  not match the name of the calling package (JPEGTurbo).  This can lead to
  problems in calling code that expects find_package() result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  src/cmake/modules/FindJPEGTurbo.cmake:46 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  src/cmake/checked_find_package.cmake:127 (find_package)
  src/cmake/externalpackages.cmake:144 (checked_find_package)
  CMakeLists.txt:166 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found JPEG: /nix/store/8pm15cppsc99va4csmp5cywk1mwsn7zl-libjpeg-turbo-3.1.2/lib/libjpeg.so
-- Found JPEGTurbo  
-- Using internal PugiXML
-- Not using Python -- disabled  
-- Found PNG 1.6.50 
-- Found BZip2 1.0.8 
-- Freetype library not found 
--     Try setting Freetype_ROOT ? 
-- Found OpenColorIO 2.4.2 
-- OpenCV library not found 
--     Try setting OpenCV_ROOT ? 
-- Could NOT find TBB (missing: TBB_DIR)
-- TBB library not found 
--     Try setting TBB_ROOT ? 
-- DCMTK library not found 
--     Try setting DCMTK_ROOT ? 
-- FFmpeg library not found 
--     Try setting FFmpeg_ROOT ? 
-- Found GIF 5.2.2 
-- Found Libheif 1.20.2 
-- LibRaw library not found 
--     Try setting LibRaw_ROOT ? 
--     Maybe this will help:  src/build-scripts/build_libraw.bash 
-- OpenJPEG library not found 
--     Try setting OpenJPEG_ROOT ? 
--     Maybe this will help:  src/build-scripts/build_OpenJPEG.bash 
CMake Warning (dev) at src/cmake/checked_find_package.cmake:105 (set):
  Cannot set "ENABLE_OpenVDB": current scope has no parent.
Call Stack (most recent call first):
  src/cmake/externalpackages.cmake:233 (checked_find_package)
  CMakeLists.txt:166 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Not using OpenVDB -- disabled (because TBB was not found) 
-- Could NOT find Ptex (missing: Ptex_DIR)
-- Found Ptex 2.4 
-- Found WebP  
-- Not using R3DSDK -- disabled  
-- Nuke library not found 
--     Try setting Nuke_ROOT ? 
CMake Error at src/cmake/modules/Findfmt.cmake:19 (string):
  string sub-command REGEX, mode MATCHALL needs at least 5 arguments total to
  command.
Call Stack (most recent call first):
  src/cmake/externalpackages.cmake:325 (find_package)
  src/cmake/externalpackages.cmake:354 (find_or_download_fmt)
  CMakeLists.txt:166 (include)


-- Found fmt  
-- Found Robinmap  
CMake Warning at src/dicom.imageio/CMakeLists.txt:11 (message):
  DICOM plugin will not be built, no DCMTK


-- FFmpeg not found: ffmpeg plugin will not be built
CMake Warning at src/jpeg2000.imageio/CMakeLists.txt:11 (message):
  Jpeg-2000 plugin will not be built


CMake Warning at src/raw.imageio/CMakeLists.txt:11 (message):
  Raw plugin will not be built


-- 

   WARNING: Qt or OpenGL not found -- 'iv' will not be built!

-- Configuring incomplete, errors occurred!
```

### Additional context

This is a dependency error. Olive uses an openimageio-2.4.15.0 instead of the latest 3+ version. Since the latest version of openimageio builds properly on nixpkgs, I'm making an issue about olive-editor instead (here).

Some suggestions for a fix I got from the nixos matrix channel:
> They just did not quote variable in their cmake module so it errors out when empty (can't find dependency or something).
> Related to `fmt` update: https://github.com/NixOS/nixpkgs/pull/431227
> That old pinned `openimageio` does not build with `fmt_11`, `fmt_10` seems fine.
> Quite ugly, but builds:
```diff
diff --git a/pkgs/by-name/ol/olive-editor/package.nix b/pkgs/by-name/ol/olive-editor/package.nix
index 1be1af06b3..110701b74a 100644
--- a/pkgs/by-name/ol/olive-editor/package.nix
+++ b/pkgs/by-name/ol/olive-editor/package.nix
@@ -14,12 +14,13 @@
   portaudio,
   imath,
   qt6,
+  fmt_10,
 }:

 let
   # https://github.com/olive-editor/olive/issues/2284
   # we patch support for 2.3+, but 2.5 fails
-  openimageio' = openimageio.overrideAttrs (old: rec {
+  openimageio' = (openimageio.override { fmt = fmt_10; }).overrideAttrs (old: rec {
     version = "2.4.15.0";
     src = (
       old.src.override {
```
> https://github.com/NixOS/nixpkgs/pull/452190

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@balsoft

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452183
