From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soci: 4.0.2 -> 4.1.2
Date: Fri, 26 Sep 2025 02:57:47 +0000
Message-ID: <446217.patch.11c2ea37a4d7@nixpkgs.nixlore.dev>
In-Reply-To: <446217@nixpkgs.nixlore.dev>
References: <446217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446217/commits/11c2ea37a4d7b4b71c4c07387f7a005e75b858f7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SOCI/soci/compare/v4.0.2...v4.1.2
---
 pkgs/development/libraries/soci/default.nix | 44 +++++++++------------
 1 file changed, 18 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
index 575ca413eaa7..258dfd705414 100644
--- a/pkgs/development/libraries/soci/default.nix
+++ b/pkgs/development/libraries/soci/default.nix
@@ -1,37 +1,29 @@
 {
-  cmake,
-  fetchFromGitHub,
-  fetchpatch,
-  sqlite,
-  libpq,
-  boost,
   lib,
   stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+  libpq,
+  sqlite,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "soci";
-  version = "4.0.2";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "SOCI";
     repo = "soci";
-    rev = "v${version}";
-    sha256 = "sha256-NE0ApbX8HG2VAQ9cg9+kX3kJQ4PR1XvWL9BlT8NphmE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vdvvqPTODC0AMDLZa2pOy5/qkZ1IuJ0PEDTN6oMJAqg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-backend-search-path.patch";
-      url = "https://github.com/SOCI/soci/commit/56c93afc467bdba8ffbe68739eea76059ea62f7a.patch";
-      sha256 = "sha256-nC/39pn3Cv5e65GgIfF3l64/AbCsfZHPUPIWETZFZAY=";
-    })
-  ];
-
   # Do not build static libraries
   cmakeFlags = [
-    "-DSOCI_STATIC=OFF"
-    "-DCMAKE_CXX_STANDARD=11"
-    "-DSOCI_TESTS=off"
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "11")
+    (lib.cmakeBool "SOCI_STATIC" false)
+    (lib.cmakeBool "SOCI_TESTS" false)
   ];
 
   nativeBuildInputs = [ cmake ];
@@ -41,11 +33,11 @@ stdenv.mkDerivation rec {
     boost
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Database access library for C++";
     homepage = "https://soci.sourceforge.net/";
-    license = licenses.boost;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ jluttine ];
+    license = lib.licenses.boost;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jluttine ];
   };
-}
+})
