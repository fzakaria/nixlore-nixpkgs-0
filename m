From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vkd3d-proton: build DLLs
Date: Tue, 14 Jul 2026 13:21:18 +0000
Message-ID: <541792.patch.de655a8b1072@nixpkgs.nixlore.dev>
In-Reply-To: <541792@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792/commits/de655a8b1072a419aca2eb997566230e6efe5808
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build 64 bit Windows dlls to use with Wine/Proton. 32 bit dlls are not
build as there are virtually no 32 bit D3D12 applications/games.
---
 pkgs/by-name/vk/vkd3d-proton/package.nix | 90 ++++++++++++++----------
 1 file changed, 53 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index 726bb86fef07..77c5911e6743 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -4,47 +4,63 @@
   glslang,
   meson,
   ninja,
+  pkgsCross,
   stdenv,
   wine,
 }:
 
 let
   sources = callPackage ./sources.nix { };
+
+  mingw64 = pkgsCross.mingw-msvcrt-x86_64;
+
+  mkVkd3dProton =
+    stdenv':
+    let
+      isWindows = stdenv'.hostPlatform.isWindows;
+    in
+    stdenv'.mkDerivation {
+      inherit (sources.vkd3d-proton) pname version src;
+
+      outputs = [
+        "out"
+        "dev"
+      ];
+
+      nativeBuildInputs = [
+        glslang
+        meson
+        ninja
+        wine
+      ];
+
+      buildInputs = lib.optionals isWindows [ mingw64.windows.pthreads ];
+
+      strictDeps = true;
+
+      postPatch = ''
+        substituteInPlace meson.build \
+          --replace-fail "vkd3d_build = vcs_tag(" \
+                         "vkd3d_build = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_build)'", \
+          --replace-fail "vkd3d_version = vcs_tag(" \
+                         "vkd3d_version = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_version)'",
+      '';
+
+      passthru = {
+        inherit sources;
+      }
+      // lib.optionalAttrs (!isWindows) {
+        # Real d3d12.dll / d3d12core.dll PE binaries
+        dll = mkVkd3dProton mingw64.stdenv;
+      };
+
+      meta = {
+        homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
+        description = "Fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
+        license = lib.licenses.lgpl21Plus;
+        maintainers = [ ];
+        platforms = if isWindows then lib.platforms.windows else wine.meta.platforms;
+      };
+    };
 in
-stdenv.mkDerivation (finalAttrs: {
-  inherit (sources.vkd3d-proton) pname version src;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    glslang
-    meson
-    ninja
-    wine
-  ];
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "vkd3d_build = vcs_tag(" \
-                     "vkd3d_build = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_build)'", \
-      --replace-fail "vkd3d_version = vcs_tag(" \
-                     "vkd3d_version = vcs_tag( fallback : '$(cat .nixpkgs-auxfiles/vkd3d_version)'",
-  '';
-
-  passthru = {
-    inherit sources;
-  };
-
-  meta = {
-    homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
-    description = "Fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    inherit (wine.meta) platforms;
-  };
-})
+mkVkd3dProton stdenv
