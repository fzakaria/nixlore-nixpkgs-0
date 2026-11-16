From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fmt_{9,10,11,12}: add pkgConfigModules and testMetaPkgConfig, use tag
Date: Mon, 16 Nov 2026 18:14:17 +0000
Message-ID: <589113.patch.979033f75baf@nixpkgs.nixlore.dev>
In-Reply-To: <589113@nixpkgs.nixlore.dev>
References: <589113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589113/commits/979033f75baf224413e1c8b885aceb1506ce61f0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 0bb3408e4a84..5332bda56ff6 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -11,6 +11,7 @@
   openimageio,
   fcitx5,
   spdlog,
+  testers,
 }:
 
 let
@@ -20,7 +21,7 @@ let
       hash,
       patches ? [ ],
     }:
-    stdenv.mkDerivation {
+    stdenv.mkDerivation (finalAttrs: {
       pname = "fmt";
       inherit version;
 
@@ -32,7 +33,7 @@ let
       src = fetchFromGitHub {
         owner = "fmtlib";
         repo = "fmt";
-        rev = version;
+        tag = finalAttrs.version;
         inherit hash;
       };
 
@@ -53,13 +54,14 @@ let
           fcitx5
           spdlog
           ;
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       };
 
       __structuredAttrs = true;
 
       meta = {
         # last successful hydra build on darwin was in 2025
-        broken = lib.versionOlder version "11" && stdenv.hostPlatform.isDarwin;
+        broken = lib.versionOlder finalAttrs.version "11" && stdenv.hostPlatform.isDarwin;
         description = "Small, safe and fast formatting library";
         longDescription = ''
           fmt (formerly cppformat) is an open-source formatting library. It can be
@@ -68,15 +70,16 @@ let
         homepage = "https://fmt.dev/";
         changelog =
           let
-            ext = if lib.versionOlder version "10" then "rst" else "md";
+            ext = if lib.versionOlder finalAttrs.version "10" then "rst" else "md";
           in
-          "https://github.com/fmtlib/fmt/blob/${version}/ChangeLog.${ext}";
+          "https://github.com/fmtlib/fmt/blob/${finalAttrs.version}/ChangeLog.${ext}";
         downloadPage = "https://github.com/fmtlib/fmt/";
         maintainers = [ ];
         license = lib.licenses.mit;
         platforms = lib.platforms.all;
+        pkgConfigModules = [ "fmt" ];
       };
-    };
+    });
 in
 {
   fmt_9 = generic {
