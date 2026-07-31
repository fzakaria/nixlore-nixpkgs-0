From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vid-stab: 1.1.1-unstable-2025-08-21 -> 1.1.2
Date: Fri, 31 Jul 2026 21:46:07 +0000
Message-ID: <547905.patch.732d820b3286@nixpkgs.nixlore.dev>
In-Reply-To: <547905@nixpkgs.nixlore.dev>
References: <547905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547905/commits/732d820b3286f120281674a081225bffee5f3422
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/georgmartius/vid.stab/compare/v1.1.1...v1.1.2
---
 .../development/libraries/vid-stab/default.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
index 45572f8ee12b..c79335bda27e 100644
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ b/pkgs/development/libraries/vid-stab/default.nix
@@ -6,29 +6,21 @@
   openmp,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vid.stab";
-  version = "1.1.1-unstable-2025-08-21";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "georgmartius";
     repo = "vid.stab";
-    rev = "4bd81e3cdd778e2e0edc591f14bba158ec40cfa1";
-    hash = "sha256-imSy1ywpGWbghP65NoPgUJBJmHUY5OsLWmIXk6Q1MQ4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8YyIBYp3/tThQBrnZsiusKyhP2kO0qAsxTwy9mVQiRk=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   propagatedBuildInputs = lib.optionals stdenv.cc.isClang [ openmp ];
 
-  # Fix the build with CMake 4.
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail \
-        'cmake_minimum_required (VERSION 2.8.5)' \
-        'cmake_minimum_required (VERSION 3.10)'
-  '';
-
   meta = {
     description = "Video stabilization library";
     homepage = "http://public.hronopik.de/vid.stab/";
@@ -36,4 +28,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
