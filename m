From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] progress-tracker: 1.6 -> 1.7.1
Date: Sun, 07 Dec 2025 16:49:17 +0000
Message-ID: <468721.patch.561a9ccc3691@nixpkgs.nixlore.dev>
In-Reply-To: <468721@nixpkgs.nixlore.dev>
References: <468721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468721/commits/561a9ccc36919289434d8fc2d4ce9ef410a40761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/smolBlackCat/progress-tracker/compare/v1.6...v1.7.1
(cherry picked from commit 327cd54a090eaa895ac5fd9012aae8a8179ccbe6)
---
 pkgs/by-name/pr/progress-tracker/package.nix | 24 ++++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
index f67d334d5440..424e1d4cf030 100644
--- a/pkgs/by-name/pr/progress-tracker/package.nix
+++ b/pkgs/by-name/pr/progress-tracker/package.nix
@@ -5,21 +5,23 @@
   fetchFromGitHub,
   gtkmm4,
   libadwaita,
-  pcre2,
+  libuuid,
   pkg-config,
+  spdlog,
   stdenv,
   tinyxml-2,
   wrapGAppsHook4,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "progress-tracker";
-  version = "1.6";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "smolBlackCat";
     repo = "progress-tracker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uUw3+BJWRoCT1VH27SZBEBRsEbbpaP4IahKonfSOyeM=";
+    hash = "sha256-ejXN10OyzvHi7n0ph7pnAxgonqexv1d3Yxi3s7ej2i4=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
@@ -32,19 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
     catch2_3
     gtkmm4
     libadwaita
-    pcre2
+    libuuid
+    spdlog
     tinyxml-2
   ];
 
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail "/usr/bin/" "${placeholder "out"}/bin/"
-
-    substituteInPlace po/CMakeLists.txt \
-      --replace-fail "/usr/share/" "${placeholder "out"}/share/"
+  cmakeFlags = [
+    (lib.cmakeBool "DEVELOPMENT" false)
+  ];
 
-    substituteInPlace data/CMakeLists.txt \
-      --replace-fail "/usr/share/" "${placeholder "out"}/share/"
+  postInstall = ''
+    glib-compile-schemas "$out"/share/glib-2.0/schemas
   '';
 
   meta = {
