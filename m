From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arguments: unstable-2015-11-30 -> 1.4.60-unstable-2023-01-18
Date: Sun, 30 Nov 2025 10:52:10 +0000
Message-ID: <466531.patch.3cf424d5c012@nixpkgs.nixlore.dev>
In-Reply-To: <466531@nixpkgs.nixlore.dev>
References: <466531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466531/commits/3cf424d5c0124837165b9a84fc2908e9126ef54a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0939cee74b35cf96b4f444798415556f27ecd52)
---
 pkgs/by-name/ar/arguments/package.nix | 29 +++++++++++----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ar/arguments/package.nix b/pkgs/by-name/ar/arguments/package.nix
index eb23f0d13cca..178aa5ed89ec 100644
--- a/pkgs/by-name/ar/arguments/package.nix
+++ b/pkgs/by-name/ar/arguments/package.nix
@@ -5,36 +5,31 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "arguments";
-  version = "unstable-2015-11-30";
-
-  owner = "BIC-MNI";
+  version = "1.4.60-unstable-2023-01-18";
 
   src = fetchFromGitHub {
-    inherit owner;
+    owner = "BIC-MNI";
     repo = "arguments";
-    rev = "b3aad97f6b6892cb8733455d0d448649a48fa108";
-    sha256 = "1ar8lm1w1jflz3vdmjr5c4x6y7rscvrj78b8gmrv79y95qrgzv6s";
+    rev = "ed7c4c126b800d4312469e3cd3999a31e96fed0e";
+    hash = "sha256-1QxVZ17zSqx5P9nGAXHf7Fj86fuGn17PllGXFqyYJUo=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  #cmakeFlags = [ "-DLIBMINC_DIR=${libminc}/lib" "-DBICPL_DIR=${bicpl}/lib" ];
-
-  doCheck = false;
-  # internal_volume_io.h: No such file or directory
+  doCheck = false; # test binary not built by cmake
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  meta = with lib; {
-    homepage = "https://github.com/${owner}/arguments";
+  meta = {
+    homepage = "https://github.com/BIC-MNI/arguments";
     description = "Library for argument handling for MINC programs";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
   };
 }
