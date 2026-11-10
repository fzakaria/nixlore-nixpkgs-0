From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macaulay2: make downloading docs optional
Date: Tue, 10 Nov 2026 19:49:03 +0000
Message-ID: <586344.patch.e8f4a4280add@nixpkgs.nixlore.dev>
In-Reply-To: <586344@nixpkgs.nixlore.dev>
References: <586344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586344/commits/e8f4a4280add41cf6d600c6fa2e85ac149db2023
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index c63285de0ca0..2fac011f30e3 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -71,11 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kYxqbMKW+7r6nI4i3o7vvJVf0TGRVLaDviZTFx3PTBI=";
   };
 
-  docs = fetchurl {
-    url = "https://macaulay2.com/Downloads/OtherSourceCode/Macaulay2-docs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0+ilvDh87Gmwzx0bLhT6nnadcPwgU3uB6pKhP9VqW0Q=";
-  };
-
   buildInputs = [
     blas
     boehmgc
@@ -179,10 +174,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preBuild = lib.optionalString downloadDocs ''
-    ln -s ${finalAttrs.docs} ../tarfiles/${finalAttrs.docs.name}
-    make -C libraries all-in-Macaulay2-docs
-  '';
+  preBuild =
+    let
+      docs = fetchurl {
+        url = "https://macaulay2.com/Downloads/OtherSourceCode/Macaulay2-docs-${finalAttrs.version}.tar.gz";
+        hash = "sha256-0+ilvDh87Gmwzx0bLhT6nnadcPwgU3uB6pKhP9VqW0Q=";
+      };
+    in
+    lib.optionalString downloadDocs ''
+      ln -s ${docs} ../tarfiles/${docs.name}
+      make -C libraries all-in-Macaulay2-docs
+    '';
 
   buildFlags = lib.optionals downloadDocs [
     "MakeDocumentation=false"
