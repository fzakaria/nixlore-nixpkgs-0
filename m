From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lean3: 3.51.0 -> 3.51.1c
Date: Sat, 17 Oct 2026 16:16:54 +0000
Message-ID: <575317.patch.9bb24b31af77@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317/commits/9bb24b31af77d5c31c8f06c3bd63b08439d8a9ee
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean3/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/le/lean3/package.nix b/pkgs/by-name/le/lean3/package.nix
index 7311994456a5..7e6510c6053d 100644
--- a/pkgs/by-name/le/lean3/package.nix
+++ b/pkgs/by-name/le/lean3/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   gmp,
   coreutils,
@@ -10,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "lean";
-  version = "3.51.0";
+  version = "3.51.1c"; # last version
 
   src = fetchFromGitHub {
     owner = "leanprover-community";
@@ -19,19 +18,10 @@ stdenv.mkDerivation rec {
     # from. this is then used to check whether an olean file should be
     # rebuilt. don't use a tag as rev because this will get replaced into
     # src/githash.h.in in preConfigure.
-    rev = "9fc1dee97a72a3e34d658aefb4b8a95ecd3d477c";
-    hash = "sha256-Vcsph4dTNLafeaTtVwJS8tWoWCgcP6pxF0ssZDE/YfM=";
+    rev = "f91b574c40ad862c5134d48995ad083fe48e4cd4";
+    hash = "sha256-Z2DohYFZF58KVzXlmIoXl6y9jsiRuZaCLOesjpwosz0=";
   };
 
-  patches = [
-    # Fix gcc-13 build failure
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/leanprover-community/lean/commit/21d264a66d53b0a910178ae7d9529cb5886a39b6.patch";
-      hash = "sha256-hBm2QNFS1jdoR6LUQHLReKxMKv7kbkrkrTGJ43YnvfA=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ gmp ];
 
@@ -68,8 +58,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = true;
     description = "Automatic and interactive theorem prover";
     homepage = "https://leanprover.github.io/";
     changelog = "https://github.com/leanprover-community/lean/blob/v${version}/doc/changes.md";
