From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] solarus-quest-editor: un-vendor qlementine within nixpkgs; refactor
Date: Mon, 04 Aug 2025 20:31:26 +0000
Message-ID: <431017.patch.9acb58f589bd@nixpkgs.nixlore.dev>
In-Reply-To: <431017@nixpkgs.nixlore.dev>
References: <431017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431017/commits/9acb58f589bd7dd0fc3cea82a51415683a1b5d04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/solarus-quest-editor/package.nix       | 29 +++++--------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 124e26d348f2..d6b80649daad 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchFromGitHub,
   replaceVars,
+  qlementine,
   cmake,
   ninja,
   luajit,
@@ -16,24 +16,9 @@
   libvorbis,
   solarus,
   glm,
-  qt6Packages,
-  kdePackages,
+  qt6,
 }:
 
-let
-  qlementine-src = fetchFromGitHub {
-    owner = "oclero";
-    repo = "qlementine";
-    tag = "v1.2.0";
-    hash = "sha256-25PKOpQl3IkBXX14gt8KKYXXJKeutQ75O7BftEqCAxk=";
-  };
-
-  inherit (qt6Packages)
-    qtbase
-    qttools
-    wrapQtAppsHook
-    ;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "solarus-quest-editor";
   version = "2.0.0";
@@ -46,15 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (replaceVars ./qlementine-src.patch { inherit qlementine-src; })
+    (replaceVars ./qlementine-src.patch { qlementine-src = qlementine.src; })
   ];
 
   strictDeps = true;
   nativeBuildInputs = [
     cmake
     ninja
-    qttools
-    wrapQtAppsHook
+    qt6.qttools
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -67,8 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     libmodplug
     libvorbis
     solarus
-    qtbase
-    kdePackages.qtsvg
+    qt6.qtbase
+    qt6.qtsvg
     glm
   ];
 
