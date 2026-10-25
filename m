From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] liblcf: modernize
Date: Sun, 25 Oct 2026 22:11:05 +0000
Message-ID: <578992.patch.9014f0f61525@nixpkgs.nixlore.dev>
In-Reply-To: <578992@nixpkgs.nixlore.dev>
References: <578992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578992/commits/9014f0f61525c7f773c2453e183aa489170bb290
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblcf/package.nix | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/liblcf/package.nix b/pkgs/by-name/li/liblcf/package.nix
index c4b53c507c69..3b524c109b73 100644
--- a/pkgs/by-name/li/liblcf/package.nix
+++ b/pkgs/by-name/li/liblcf/package.nix
@@ -2,28 +2,34 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
   autoreconfHook,
-  pkg-config,
   expat,
-  icu74,
+  icu,
   inih,
+  pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblcf";
-  # When updating this package, you should probably also update
-  # easyrpg-player and libretro.easyrpg
   version = "0.8.1";
 
+  # nixpkgs-update: no auto update
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "EasyRPG";
     repo = "liblcf";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-jIk55+n8wSk3Z3FPR18SE7U3OuWwmp2zJgvSZQBB2l0=";
   };
 
-  strictDeps = true;
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -32,22 +38,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     expat
-    icu74
+    icu
     inih
   ];
 
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   enableParallelBuilding = true;
   enableParallelChecking = true;
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  passthru.updateScript = nix-update-script { };
+  passthru.tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
 
   meta = {
     description = "Library to handle RPG Maker 2000/2003 and EasyRPG projects";
     homepage = "https://github.com/EasyRPG/liblcf";
+    changelog = "https://github.com/EasyRPG/liblcf/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "liblcf" ];
   };
 })
