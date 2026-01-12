From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gancio: fix build by pinning nodejs
Date: Mon, 12 Jan 2026 14:54:40 +0000
Message-ID: <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
In-Reply-To: <479380@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380/commits/264741c191a6be7d9a09c35d22dbfdc1457c2a03
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gancio/package.nix                 | 14 ++++++++++++--
 .../ga/gancio/plugin-telegram-bridge/default.nix   | 14 ++++++++++++--
 pkgs/by-name/ga/gancio/plugins.nix                 |  4 ++--
 pkgs/top-level/all-packages.nix                    |  4 +---
 4 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
index a3aa4f975ca3..26447e7ca255 100644
--- a/pkgs/by-name/ga/gancio/package.nix
+++ b/pkgs/by-name/ga/gancio/package.nix
@@ -4,10 +4,11 @@
   fetchFromGitLab,
   fetchYarnDeps,
 
+  yarn,
   yarnConfigHook,
   yarnBuildHook,
   yarnInstallHook,
-  nodejs,
+  nodejs_22,
   pkg-config,
 
   vips,
@@ -17,6 +18,15 @@
   nix-update-script,
 }:
 
+let
+  # The latest nodejs is always used in yarn, leading to build issues when it's
+  # different from the pinned one.
+  nodejs = nodejs_22;
+  yarnConfigHook' = yarnConfigHook.override {
+    yarn = yarn.override { inherit nodejs; };
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "gancio";
   version = "1.28.2";
@@ -35,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
+    yarnConfigHook'
     yarnBuildHook
     yarnInstallHook
     nodejs
diff --git a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
index 3ec2fc9fab2d..52e4c876d4ba 100644
--- a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
+++ b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
@@ -3,12 +3,22 @@
   stdenv,
   fetchFromGitLab,
   fetchYarnDeps,
+  yarn,
   yarnConfigHook,
   yarnInstallHook,
-  nodejs,
+  nodejs_22,
   nix-update-script,
 }:
 
+let
+  # The latest nodejs is always used in yarn, leading to build issues when it's
+  # different from the pinned one.
+  nodejs = nodejs_22;
+  yarnConfigHook' = yarnConfigHook.override {
+    yarn = yarn.override { inherit nodejs; };
+  };
+in
+
 stdenv.mkDerivation rec {
   pname = "gancio-plugin-telegram-bridge";
   version = "1.0.6";
@@ -32,7 +42,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
+    yarnConfigHook'
     yarnInstallHook
     nodejs
   ];
diff --git a/pkgs/by-name/ga/gancio/plugins.nix b/pkgs/by-name/ga/gancio/plugins.nix
index c3816f7e2a5e..cdecfdd0be21 100644
--- a/pkgs/by-name/ga/gancio/plugins.nix
+++ b/pkgs/by-name/ga/gancio/plugins.nix
@@ -1,4 +1,4 @@
-{ callPackage, nodejs }:
+{ callPackage }:
 {
-  telegram-bridge = callPackage ./plugin-telegram-bridge { inherit nodejs; };
+  telegram-bridge = callPackage ./plugin-telegram-bridge { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 700ae2629131..98741c8665b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1565,9 +1565,7 @@ with pkgs;
 
   gams = callPackage ../tools/misc/gams (config.gams or { });
 
-  gancioPlugins = recurseIntoAttrs (
-    callPackage ../by-name/ga/gancio/plugins.nix { inherit (gancio) nodejs; }
-  );
+  gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
 
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
