From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ossim: 2.12.0 -> 2.12.1-unstable-2026-07-24
Date: Sat, 01 Aug 2026 11:44:42 +0000
Message-ID: <548057.patch.2c42a6a74fe8@nixpkgs.nixlore.dev>
In-Reply-To: <548057@nixpkgs.nixlore.dev>
References: <548057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548057/commits/2c42a6a74fe82dc6455a1b10396183cf29f2b452
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update ossim to the latest version from master to make it working with
cmake 4.3.
---
 pkgs/by-name/os/ossim/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/os/ossim/package.nix b/pkgs/by-name/os/ossim/package.nix
index 961515c2bff7..a953bc32267f 100644
--- a/pkgs/by-name/os/ossim/package.nix
+++ b/pkgs/by-name/os/ossim/package.nix
@@ -3,8 +3,9 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  cmake,
   makeWrapper,
+
+  cmake,
   curl,
   freetype,
   geos,
@@ -12,26 +13,29 @@
   libgeotiff,
   libjpeg,
   libtiff,
+  libuuid,
   proj,
   sqlite,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ossim";
-  version = "2.12.0";
+  version = "2.12.1-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "ossimlabs";
     repo = "ossim";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-nVQN+XnCYpVQSkgKsolqbR3KtPGTkvpym4cDl7IqjUc=";
+    rev = "9efc0b6a21af7e0017fe2a40027026e9f887ed59";
+    hash = "sha256-ExW1tpFe7LAKAj9JqZchJepP648hooF33ue0kDL+q+A=";
   };
 
   patches = [
-    # Fixed build error gcc version 15.0.1
+    # Fix incorrect (non-"ossim/"-prefixed) includes that a few files use,
+    # inconsistent with the rest of the tree, causing them to fail to find headers.
+    # https://github.com/ossimlabs/ossim/pull/357
     (fetchpatch {
-      url = "https://github.com/ossimlabs/ossim/commit/13b9fa9ae54f79a7e7728408de6246e00d38f399.patch";
-      hash = "sha256-AKzOT+JurB/54gvzn2a5amw+uIupaNxssnEhc8CSfPM=";
+      url = "https://github.com/ossimlabs/ossim/commit/2350b9995d0020ad07f0f4dfa2c3b032c951c57f.patch";
+      hash = "sha256-CznnxF8lU+xIn/XNXKdAJy1eVtffBVCN3dLywGvvuPg=";
     })
   ];
 
@@ -54,11 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
     libgeotiff
     libjpeg
     libtiff
+    libuuid
     proj
     sqlite
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "USE_OSSIM_JSONCPP" false)
     (lib.cmakeBool "BUILD_OSSIM_TESTS" false)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ];
