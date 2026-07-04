From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 02.05.00.67 -> 02.08.00.50
Date: Sat, 04 Jul 2026 23:16:05 +0000
Message-ID: <518218.c4884105622@nixpkgs.nixlore.dev>
In-Reply-To: <518218@nixpkgs.nixlore.dev>
References: <518218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518218#issuecomment-4884105622
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @liberodark, I had some trouble with the build so I put GLM 5.2 on it to sort through the issues, here's a summary of what it did to fix it so I could get Bambu up and running...  it worked for me, but feel free to ignore it if it's not helpful.

## `bambu-studio` `02.05.00.67 -> 02.08.00.50` — build fixes

The `02.05.00.67 -> 02.08.00.50` bump needs more than the OpenCV patch fix — five issues in total. I've built it end-to-end on Nix; here's everything that was needed.

> [!NOTE]
> All patches referenced below live in `pkgs/by-name/ba/bambu-studio/patches/`. Two are regenerated in place; two are new files.

## Patches

### 1. Regenerate `dont-link-opencv-world-bambu.patch`

Upstream added `${_cgal_tgt}` + `assimp::assimp` after `opencv_world` in `target_link_libraries(libslic3r …)`, so the old trailing context (`)`, `if(NOT WIN32)`) no longer matches and `Hunk #1 FAILED`. The file was also missing its trailing newline (`patch unexpectedly ends in middle of line` / `git apply` rejects as "corrupt patch").

New hunk:
```diff
@@ -627,7 +627,8 @@ target_link_libraries(libslic3r
     ${OCCT_LIBS}
     Clipper2
     mcut
-    opencv_world
+    opencv_core
+    opencv_imgproc
     ${_cgal_tgt}
     assimp::assimp
     )
```
### 2. Regenerate `no-cereal.patch`

The `src/slic3r/CMakeLists.txt` hunk is stale: upstream reformatted `target_link_libraries(libslic3r_gui …)` to span multiple lines and added `${HPDF_LIBRARY}`, so the old single-line context fails (`Hunk #1 FAILED at 671`).

New hunk:
```diff
@@ -743,10 +743,10 @@ else ()
     find_library(HPDF_LIBRARY NAMES hpdf)
 endif ()

-target_link_libraries(libslic3r_gui libslic3r cereal imgui imguizmo minilzo GLEW::GLEW OpenGL::GL hidapi
+target_link_libraries(libslic3r_gui libslic3r imgui imguizmo minilzo GLEW::GLEW OpenGL::GL hidapi
     ${HPDF_LIBRARY}
     ${wxWidgets_LIBRARIES} glfw libcurl OpenSSL::SSL OpenSSL::Crypto)
-#target_link_libraries(libslic3r_gui libslic3r cereal imgui imguizmo minilzo GLEW::GLEW OpenGL::GL hidapi libcurl OpenSSL::SSL OpenSSL::Crypto ${wxWidgets_LIBRARIES} glfw)
+#target_link_libraries(libslic3r_gui libslic3r imgui imguizmo minilzo GLEW::GLEW OpenGL::GL hidapi libcurl OpenSSL::SSL OpenSSL::Crypto ${wxWidgets_LIBRARIES} glfw)
```
### 3. New patch `deviceweb-no-nodejs.patch`

v02.08.00.50 adds `src/slic3r/GUI/DeviceWeb/CMakeLists.txt`, which **downloads Node.js + pnpm at configure time** and runs `pnpm install` / `pnpm run build` at build time. Neither can run in the Nix sandbox.

The patch strips `prepare_node_env()` + the `device_page_build` custom command/target while keeping the DeviceWeb C++ source list. The web bundle is instead built offline (see `devicePageDist` below).

### 4. New patch `hpdf-include.patch`

nixpkgs `libharu` installs headers flat (`include/hpdf.h`), but upstream includes `<hpdf/hpdf.h>`. One-line change in `src/slic3r/GUI/Overview/AssemblyStepsUtils.cpp`:
```diff
-#include <hpdf/hpdf.h>
+#include <hpdf.h>
```
## `package.nix` changes

- Add `assimp` and `libharu` to `buildInputs` — upstream now does `find_package(assimp REQUIRED)` + links `assimp::assimp`, and adds `find_library(HPDF_LIBRARY)` for PDF export.
- Add `-I${libharu}/include` to `NIX_CFLAGS_COMPILE` — BambuStudio looks up libharu via `find_library` only, so its include dir isn't on the compile path automatically.
- `LIBNOISE_INCLUDE_DIR`: `${libnoise}/include` → `${libnoise}/include/noise`. nixpkgs libnoise installs `include/noise/noise.h`; the new `FuzzySkin.cpp` does `#include "noise.h"`, so the include dir must be the `noise/` subdir.
- Add a `devicePageDist` derivation that builds the `device_page` vite bundle offline:
  - `fetchPnpmDeps` + `pnpmConfigHook`
  - **pnpm 10** specifically, because the lockfile was generated with pnpm 10.12.1 and uses `pnpm.overrides` — a field pnpm 11 no longer reads, which fails with `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH`.
- Add a `preConfigure` that copies the built `dist` into `resources/web/device_page/dist/` before the CMake build. (**`preConfigure`, not `preBuild`** — the cmake build runs in a separate `build/` dir, so relative paths in `preBuild` land in the wrong place.)

### New `package.nix` arguments
```nix
assimp,
fetchPnpmDeps,
nodejs,
pnpm_10,
pnpmConfigHook,
writableTmpDirAsHomeHook,
libharu,
```
### `devicePageDist` derivation (added inside the `let`)
```nix
pnpm = pnpm_10;
devicePageDist = stdenv.mkDerivation {
  pname = "bambu-studio-device-page";
  inherit (finalAttrs) version src;
  sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";

  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    sourceRoot = "${finalAttrs.src.name}/src/slic3r/GUI/DeviceWeb/device_page";
    inherit pnpm;
    fetcherVersion = 3;
    hash = "sha256-bib4YXWfbBRmU67uVIsPCfsp8GV4G2DyRstrUyH9n6c=";
  };

  nativeBuildInputs = [
    nodejs
    pnpm
    pnpmConfigHook
    writableTmpDirAsHomeHook
  ];

  # pnpmConfigHook installs node_modules offline during the configure phase.
  buildPhase = ''
    runHook preBuild
    pnpm run build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r dist/. $out/
    runHook postInstall
  '';
};
```
### `preConfigure` (populates the bundle the stripped CMake would have built)
```nix
preConfigure = ''
  mkdir -p resources/web/device_page/dist
  cp -r ${devicePageDist}/. resources/web/device_page/dist/
'';
```
### Other `env` / `cmakeFlags` edits
```diff
     "-I${opencv}/include/opencv4"
+    "-I${libharu}/include"
   ];
```
```diff
-    (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${libnoise}/include")
+    (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${libnoise}/include/noise")
     (lib.cmakeFeature "LIBNOISE_LIBRARY" "${libnoise}/lib/libnoise-static.a")
```
## Verification

I verified the full build succeeds:
```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --print-out-paths .#bambu-studio
```
- Binary runs: `bambu-studio --help` → `BambuStudio-02.08.00.50`
- `share/BambuStudio/web/device_page/dist/` is populated (`index.html`, `assets/`, `img/`)
- `checkPhase` runs cleanly (no tests built, as before — `SLIC3R_BUILD_TESTS=false`)
- `pnpmDeps` hash: `sha256-bib4YXWfbBRmU67uVIsPCfsp8GV4G2DyRstrUyH9n6c=` (fetcherVersion 3)
