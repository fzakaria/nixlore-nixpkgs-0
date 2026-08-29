From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kivy: fix builds on `aarch64-darwin`
Date: Sat, 29 Aug 2026 19:50:46 +0000
Message-ID: <557801.patch.4eb88542066f@nixpkgs.nixlore.dev>
In-Reply-To: <557801@nixpkgs.nixlore.dev>
References: <557801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557801/commits/4eb88542066f42f4267be9f3f11ebb2046279fa6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index ddf14b3be159..6599cf34feb7 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -11,10 +11,12 @@
   libGL,
   libx11,
   mtdev,
+  python3,
   SDL2,
   SDL2_image,
   SDL2_ttf,
   SDL2_mixer,
+  angle,
   withGstreamer ? true,
   gst_all_1,
   pygments,
@@ -66,6 +68,9 @@ buildPythonPackage (finalAttrs: {
     libx11
     mtdev
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    angle
+  ]
   ++ lib.optionals withGstreamer (
     with gst_all_1;
     [
@@ -99,9 +104,15 @@ buildPythonPackage (finalAttrs: {
         "-Wno-error=incompatible-pointer-types"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # fatal error: 'Python.h' file not found
+        "-I${python3}/include/${python3.libPrefix}"
         "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
       ]
     );
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    KIVY_ANGLE_INCLUDE_DIR = "${lib.getInclude angle}/include";
+    KIVY_ANGLE_LIB_DIR = "${lib.getLib angle}/lib";
   };
 
   /*
