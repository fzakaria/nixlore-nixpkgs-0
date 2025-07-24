From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plutovg: Add module testers
Date: Thu, 24 Jul 2025 15:49:06 +0000
Message-ID: <428096.patch.c8366fed2721@nixpkgs.nixlore.dev>
In-Reply-To: <428096@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096/commits/c8366fed2721f206d9bd441635062564cd60ecbf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plutovg/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/pl/plutovg/package.nix b/pkgs/by-name/pl/plutovg/package.nix
index 19aff76514a5..d5292b92de65 100644
--- a/pkgs/by-name/pl/plutovg/package.nix
+++ b/pkgs/by-name/pl/plutovg/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
+  fontFaceCache ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plutovg";
@@ -16,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "PLUTOVG_DISABLE_FONT_FACE_CACHE_LOAD" (!fontFaceCache))
     # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
     # (setting it to an absolute path causes include files to go to $out/$out/include,
     #  because the absolute path is interpreted with root at $out).
@@ -27,11 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "plutovg" ];
+      versionCheck = true;
+    };
+  };
+
   meta = {
     homepage = "https://github.com/sammycage/plutovg/";
     changelog = "https://github.com/sammycage/plutovg/releases/tag/v${finalAttrs.version}";
     description = "Tiny 2D vector graphics library in C";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eymeric ];
+    pkgConfigModules = [ "plutovg" ];
   };
 })
