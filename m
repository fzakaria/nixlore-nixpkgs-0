From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aaaaxy: update to 1.8.34 with Darwin support
Date: Tue, 19 May 2026 00:45:19 +0000
Message-ID: <521773.patch.7c4803dd81bc@nixpkgs.nixlore.dev>
In-Reply-To: <521773@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773/commits/7c4803dd81bcc2d613cb319f338bf46f68a19715
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refresh the release source and Go module hash, pin the required Go toolchain, apply the Linux GL loader vendor patch consistently across platforms, and expose Linux runtime libraries through the launcher. Add Darwin support and maintainership.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/aa/aaaaxy/package.nix | 136 ++++++++++++++++++++---------
 1 file changed, 93 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 71efc3a1415b..7ed7e9756c14 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   alsa-lib,
+  icnsify,
   libGL,
   libx11,
   libxcursor,
@@ -16,27 +18,33 @@
   zip,
   advancecomp,
   makeWrapper,
+  installShellFiles,
+  imagemagick,
   nixosTests,
   strip-nondeterminism,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "aaaaxy";
-  version = "1.6.301";
+  version = "1.8.34";
 
   src = fetchFromGitHub {
     owner = "divVerent";
     repo = "aaaaxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MWJ1k7Ps9jZa+AVNrvqRGMr3Mb0jd54NxGGylDI8VXo=";
+    hash = "sha256-NpctVSTJdPSFTWG7af4MGC1v/tlolFbWQQKHAe3aegU=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-2tx+Uba2x2jYiEUUiHkr2nTp0BB6BgiAdW7UgRBQqSU=";
+  # The vendor source patch below must be applied on every platform so this
+  # fixed-output hash does not vary between Linux and Darwin.
+  vendorHash = "sha256-S+KO9Fkcj+KRZMUshSxdZJEAwS8dBO77ihYLieGChV8=";
 
   buildInputs = [
-    alsa-lib
     libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
     libx11
     libxcursor
     libxext
@@ -53,6 +61,11 @@ buildGoModule (finalAttrs: {
     advancecomp
     makeWrapper
     strip-nondeterminism
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    imagemagick
+    icnsify
   ];
 
   outputs = [
@@ -66,60 +79,96 @@ buildGoModule (finalAttrs: {
     substituteInPlace scripts/build-licenses.sh --replace-fail \
       '$GO run ''${GO_FLAGS} github.com/google/go-licenses' 'go-licenses'
 
-    patchShebangs scripts/
+    patchShebangs scripts/ # also handles the plist.sh
     substituteInPlace scripts/regression-test-demo.sh \
       --replace-fail 'sh scripts/run-timedemo.sh' "$testing_infra/scripts/run-timedemo.sh"
 
-    substituteInPlace Makefile --replace-fail \
-      'CPPFLAGS ?= -DNDEBUG' \
-      'CPPFLAGS ?= -DNDEBUG -D_GLFW_GLX_LIBRARY=\"${lib.getLib libGL}/lib/libGL.so\" -D_GLFW_EGL_LIBRARY=\"${lib.getLib libGL}/lib/libEGL.so\"'
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace Makefile --replace-fail \
+        'CPPFLAGS ?= -DNDEBUG' \
+        'CPPFLAGS ?= -DNDEBUG -D_GLFW_GLX_LIBRARY=\"${lib.getLib libGL}/lib/libGL.so\" -D_GLFW_EGL_LIBRARY=\"${lib.getLib libGL}/lib/libEGL.so\"'
+    ''}
   '';
 
-  overrideModAttrs = (
-    _: {
-      # We can't patch in the path to libGL directly because
-      # this is a fixed output derivation and when the path to libGL
-      # changes, the hash would change.
-      # To work around this, use environment variables.
-      postBuild = ''
+  overrideModAttrs = old: {
+    # We can't patch in the path to libGL directly because
+    # this is a fixed output derivation and when the path to libGL
+    # changes, the hash would change.
+    # To work around this, use environment variables.
+    postBuild = (old.postBuild or "") + ''
+      if ! grep -q '^[[:space:]]*"os"' 'vendor/github.com/hajimehoshi/ebiten/v2/internal/graphicsdriver/opengl/gl/procaddr_linbsd.go'; then
         substituteInPlace 'vendor/github.com/hajimehoshi/ebiten/v2/internal/graphicsdriver/opengl/gl/procaddr_linbsd.go' \
           --replace-fail \
           'import (' \
-          'import ("os"' \
-          --replace-fail \
-          '{"libGL.so", "libGL.so.2", "libGL.so.1", "libGL.so.0"}' \
-          '{os.Getenv("EBITENGINE_LIBGL")}' \
-          --replace-fail \
-          '{"libGLESv2.so", "libGLESv2.so.2", "libGLESv2.so.1", "libGLESv2.so.0"}' \
-          '{os.Getenv("EBITENGINE_LIBGLESv2")}'
-      '';
-    }
-  );
+          'import (
+        "os"'
+      fi
+      substituteInPlace 'vendor/github.com/hajimehoshi/ebiten/v2/internal/graphicsdriver/opengl/gl/procaddr_linbsd.go' \
+        --replace-fail \
+        '{"libGL.so", "libGL.so.2", "libGL.so.1", "libGL.so.0"}' \
+        '{os.Getenv("EBITENGINE_LIBGL")}' \
+        --replace-fail \
+        '{"libGLESv2.so", "libGLESv2.so.2", "libGLESv2.so.1", "libGLESv2.so.0"}' \
+        '{os.Getenv("EBITENGINE_LIBGLESv2")}'
+    '';
+  };
 
   makeFlags = [
-    "BUILDTYPE=release"
+    "BUILDTYPE=${if stdenv.hostPlatform.isDarwin then "ziprelease" else "release"}"
   ];
 
   buildPhase = ''
     runHook preBuild
-    AAAAXY_BUILD_USE_VERSION_FILE=true make $makeFlags
+    make $makeFlags
     runHook postBuild
   '';
 
+  env.AAAAXY_BUILD_USE_VERSION_FILE = true;
+
   postInstall = ''
-    install -Dm755 'aaaaxy' -t "$out/bin/"
-    install -Dm444 'aaaaxy.svg' -t "$out/share/icons/hicolor/scalable/apps/"
-    install -Dm644 'aaaaxy.png' -t "$out/share/icons/hicolor/128x128/apps/"
-    install -Dm644 'aaaaxy.desktop' -t "$out/share/applications/"
-    install -Dm644 'io.github.divverent.aaaaxy.metainfo.xml' -t "$out/share/metainfo/"
-
-    wrapProgram $out/bin/aaaaxy \
-      --set EBITENGINE_LIBGL     '${lib.getLib libGL}/lib/libGL.so' \
-      --set EBITENGINE_LIBGLESv2 '${lib.getLib libGL}/lib/libGLESv2.so'
-
-    install -Dm755 'scripts/run-timedemo.sh' -t "$testing_infra/scripts/"
-    install -Dm755 'scripts/regression-test-demo.sh' -t "$testing_infra/scripts/"
-    install -Dm644 'assets/demos/benchmark.dem' -t "$testing_infra/assets/demos/"
+    install -Dm755 aaaaxy -t "$out/bin/"
+    install -Dm644 aaaaxy.desktop -t "$out/share/applications/"
+    install -Dm644 io.github.divverent.aaaaxy.metainfo.xml -t "$out/share/metainfo/"
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm444 aaaaxy.svg -t "$out/share/icons/hicolor/scalable/apps/"
+      install -Dm644 aaaaxy.png -t "$out/share/icons/hicolor/128x128/apps/"
+
+      # Linux-specific wrappers
+      wrapProgram $out/bin/aaaaxy \
+        --prefix LD_LIBRARY_PATH : '${
+          lib.makeLibraryPath [
+            libGL
+            libx11
+            libxcursor
+            libxext
+            libxi
+            libxinerama
+            libxrandr
+            libxxf86vm
+          ]
+        }' \
+        --set EBITENGINE_LIBGL      '${lib.getLib libGL}/lib/libGL.so' \
+        --set EBITENGINE_LIBGLESv2  '${lib.getLib libGL}/lib/libGLESv2.so'
+    ''}
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # macOS app bundle creation
+      app_dir="$out/Applications/aaaaxy.app/Contents"
+      mkdir -p "$app_dir/"{MacOS,Resources}
+
+      mv "$out/bin/aaaaxy" "$app_dir/MacOS/aaaaxy"
+      mv aaaaxy.{dat,png} "$app_dir/Resources/"
+
+      magick assets/sprites/riser_small_up_0.png -filter Point -resize 1024x1024 temp_highres.png
+      icnsify temp_highres.png -o "$app_dir/Resources/icon.icns"
+
+      ./scripts/Info.plist.sh "${finalAttrs.version}" "$out/Applications/aaaaxy.app"
+    ''}
+
+    # Testing infrastructure
+    install -Dm755 scripts/{run-timedemo,regression-test-demo}.sh -t "$testing_infra/scripts/"
+    install -Dm644 assets/demos/benchmark.dem -t "$testing_infra/assets/demos/"
   '';
 
   passthru.tests = {
@@ -130,11 +179,12 @@ buildGoModule (finalAttrs: {
     description = "Nonlinear 2D puzzle platformer taking place in impossible spaces";
     mainProgram = "aaaaxy";
     homepage = "https://divverent.github.io/aaaaxy/";
+    changelog = "https://github.com/divVerent/aaaaxy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       Luflosi
       philocalyst
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
