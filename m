From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 4.16.0 -> 5.1.0
Date: Sun, 13 Sep 2026 20:34:57 +0000
Message-ID: <563004.patch.3707036baf65@nixpkgs.nixlore.dev>
In-Reply-To: <563004@nixpkgs.nixlore.dev>
References: <563004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563004/commits/3707036baf65c5d1b330eab2c2f6a0a858bfb53e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 1a943e5d0a04..ac3f6224a977 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -29,13 +29,13 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "4.16.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-DnhX3kxggnFmyYwXEPBsBA1rh4oor1oIJR5TMJk/jvc=";
+    hash = "sha256-F46bADHVe6ssQrj6oXPSi3KRGBaX//pXO3+4bMFi8Ag=";
   };
 
   patches = lib.optionals useCmakeBuild [
@@ -134,6 +134,8 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     )
     + lib.optionalString pythonBindings ''
+      # delete dangling symlink
+      rm -f $python/${python3Packages.python.sitePackages}/z3/libz3.so.*
       ln -sf $lib/lib $python/${python3Packages.python.sitePackages}/z3/lib
     '';
 
