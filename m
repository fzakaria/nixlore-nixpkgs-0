From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] virglrenderer: bump from XXX to YYY
Date: Tue, 12 Aug 2025 04:52:57 +0000
Message-ID: <432992.patch.67a2c98013dd@nixpkgs.nixlore.dev>
In-Reply-To: <432992@nixpkgs.nixlore.dev>
References: <432992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432992/commits/67a2c98013dd57a058451787bec04e0031723b22
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virglrenderer/package.nix | 25 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index b7f7f9fd69c4..5c8bee71d52b 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   meson,
   ninja,
   pkg-config,
@@ -14,21 +14,31 @@
   nativeContextSupport ? stdenv.hostPlatform.isLinux,
   vaapiSupport ? !stdenv.hostPlatform.isDarwin,
   libva,
-  vulkanSupport ? stdenv.hostPlatform.isLinux,
+  vulkanSupport ? stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin,
   vulkan-headers,
   vulkan-loader,
   gitUpdater,
+  moltenvk,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "virglrenderer";
   version = "1.1.1";
 
-  src = fetchurl {
-    url = "https://gitlab.freedesktop.org/virgl/virglrenderer/-/archive/${version}/virglrenderer-${version}.tar.bz2";
-    hash = "sha256-D+SJqBL76z1nGBmcJ7Dzb41RvFxU2Ak6rVOwDRB94rM=";
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/slp/virglrenderer.git";
+    rev = "d9752dd5fd4172e8a5694bbfb72be0e0a51f9ef3";
+    hash = "sha256-ANGduHj+QYf8fVTLiT82qlPpFBA6fhukYtWa2gvZg6E=";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace meson.build \
+      --replace-fail "libdrm_dep = dependency('libdrm', version : '>=2.4.50', required: get_option('drm').enabled())" "" \
+      --replace-fail "libdrm_dep.found()" "0"
+    substituteInPlace src/meson.build \
+      --replace-fail "libdrm_dep," ""
+  '';
+
   separateDebugInfo = true;
 
   buildInputs = [
@@ -44,7 +54,8 @@ stdenv.mkDerivation rec {
     libX11
     libdrm
     libgbm
-  ];
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && vulkanSupport) [ moltenvk ];
 
   nativeBuildInputs = [
     meson
