From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lunasvg: Add some testers and build static library when requested
Date: Thu, 24 Jul 2025 15:49:04 +0000
Message-ID: <428096.patch.351ddbe5dff2@nixpkgs.nixlore.dev>
In-Reply-To: <428096@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096/commits/351ddbe5dff201c1ff1d688a1dd5e90138e1409e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunasvg/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
index 24c02f2d1571..3dd412283d3d 100644
--- a/pkgs/by-name/lu/lunasvg/package.nix
+++ b/pkgs/by-name/lu/lunasvg/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   plutovg,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lunasvg";
@@ -26,14 +27,27 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_PLUTOVG" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
     # (setting it to an absolute path causes include files to go to $out/$out/include,
     #  because the absolute path is interpreted with root at $out).
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
-
   ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      buildInputs = [ plutovg ];
+      moduleNames = [ "lunasvg" ];
+      versionCheck = true;
+    };
+  };
+
   meta = {
     homepage = "https://github.com/sammycage/lunasvg";
     changelog = "https://github.com/sammycage/lunasvg/releases/tag/v${finalAttrs.version}";
@@ -41,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eymeric ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "lunasvg" ];
   };
 })
