From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] scipopt-gcg: 372 -> 4.0.0
Date: Fri, 21 Nov 2025 18:31:03 +0000
Message-ID: <463827.patch.6fe574fcfec7@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/6fe574fcfec78719d6f17f6de81620ff872e7b0b
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-gcg/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
index faae8574e8a7..44458717c88a 100644
--- a/pkgs/by-name/sc/scipopt-gcg/package.nix
+++ b/pkgs/by-name/sc/scipopt-gcg/package.nix
@@ -9,17 +9,18 @@
   gmp,
   bliss,
   nauty,
+  mpfr,
 }:
 
 stdenv.mkDerivation rec {
   pname = "scipopt-gcg";
-  version = "372-unstable-2025-10-11";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "gcg";
-    rev = "83a2d210a03f920dd941d547da94867deb504882";
-    hash = "sha256-wbzknCmwDhJ38gItA3DppJxSJfNK7NeIkxZVRd2kmp0=";
+    tag = "v${version}";
+    hash = "sha256-HMhb35Zkjt3yzYk6X1OfigZjJrLuelrkQyCBs/UpFjc=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
     gmp
     bliss
     nauty
+    mpfr
   ];
 
   # Fixing the error
@@ -51,11 +53,6 @@ stdenv.mkDerivation rec {
   '';
   doCheck = true;
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     maintainers = with lib.maintainers; [ fettgoenner ];
     changelog = "https://gcg.or.rwth-aachen.de/doc-3.5.0/RN${lib.versions.major version}${lib.versions.minor version}.html";
