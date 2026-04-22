From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xyce: fix build
Date: Wed, 22 Apr 2026 18:02:27 +0000
Message-ID: <512476.patch.ccc8224c30f9@nixpkgs.nixlore.dev>
In-Reply-To: <512476@nixpkgs.nixlore.dev>
References: <512476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512476/commits/ccc8224c30f9eb8956925b2ff2325e38d35efd1c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xy/xyce/package.nix | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
index 811089e03034..b3008b48cdca 100644
--- a/pkgs/by-name/xy/xyce/package.nix
+++ b/pkgs/by-name/xy/xyce/package.nix
@@ -2,6 +2,8 @@
   stdenv,
   fetchFromGitHub,
   fetchgit,
+  fetchpatch,
+  applyPatches,
   lib,
   bison,
   blas,
@@ -41,12 +43,21 @@ let
     hash = "sha256-8cvglBCykZVQk3BD7VE3riXfJ0PAEBwsoloqUsrMlBc=";
   };
 
-  regression_src = fetchFromGitHub {
-    name = "Xyce_Regression";
-    owner = "Xyce";
-    repo = "Xyce_Regression";
-    rev = "Release-${version}";
-    hash = "sha256-aA/4UpzSb+EeJ1RVkVwSKiNh7BDcLHxNDnKXZmnCBmI=";
+  regression_src = applyPatches {
+    src = fetchFromGitHub {
+      name = "Xyce_Regression";
+      owner = "Xyce";
+      repo = "Xyce_Regression";
+      rev = "Release-${version}";
+      hash = "sha256-aA/4UpzSb+EeJ1RVkVwSKiNh7BDcLHxNDnKXZmnCBmI=";
+    };
+    patches = [
+      # remove after next release
+      (fetchpatch {
+        url = "https://github.com/Xyce/Xyce_Regression/commit/a77e39e409d3ab2ae05d6dcbf08d9e42e3fd0f15.patch";
+        hash = "sha256-BJJO2qSwQf+u2HUWhdyBUwP3j4HbMPfXrAhgdzeTZgc=";
+      })
+    ];
   };
 in
 
@@ -80,7 +91,6 @@ stdenv.mkDerivation rec {
         koma-script
         optional
         framed
-        enumitem
         multirow
         newtx
         preprint
@@ -164,11 +174,14 @@ stdenv.mkDerivation rec {
     local docFiles=("doc/Users_Guide/Xyce_UG"
       "doc/Reference_Guide/Xyce_RG"
       "doc/Release_Notes/Release_Notes_${lib.versions.majorMinor version}/Release_Notes_${lib.versions.majorMinor version}")
+    # hotfix for: https://github.com/Xyce/Xyce/issues/177
+    substituteInPlace doc/Reference_Guide/Xyce_RG_macros.tex \
+      --replace-fail "\\def\\device{\\goodbreak" "\\def\\device{\\item[]\\goodbreak"
 
     # SANDIA LaTeX class and some organization logos are not publicly available see
     # https://groups.google.com/g/xyce-users/c/MxeViRo8CT4/m/ppCY7ePLEAAJ
     for img in "snllineblubrd" "snllineblk" "DOEbwlogo" "NNSA_logo"; do
-      sed -i -E "s/\\includegraphics\[height=(0.[1-9]in)\]\{$img\}/\\mbox\{\\rule\{0mm\}\{\1\}\}/" ''${docFiles[2]}.tex
+      sed -i -E "s/\\includegraphics\[height=(0.[1-9]in)\]\{$img\}/\\mbox\{\\\\rule\{0mm\}\{\1\}\}/" ''${docFiles[2]}.tex
     done
 
     install -d $doc/share/doc/${pname}-${version}/
