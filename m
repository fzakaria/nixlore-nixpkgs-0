From: "Hugo Sales" <hugo+nixpkgs@hsal.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencascade-occt: build with -fno-ipa-cp-clone on GCC 16
Date: Thu, 15 Oct 2026 23:41:09 +0000
Message-ID: <574647.patch.965c85ca4bd0@nixpkgs.nixlore.dev>
In-Reply-To: <574647@nixpkgs.nixlore.dev>
References: <574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574647/commits/965c85ca4bd0dca89d253fa0624a38b493eb747c
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 at -O3 miscompiles BRepClass3d_SClassifier::Perform. IPA-CP
redirects the recursive NCollection_UBTree::Select of the point
selector walk to the clone made for the line selector, so classifying
a point on an edge or vertex of a solid segfaults in
Extrema_ExtCC::Perform. FreeCAD hits it in booleans and isInside.

The OCCT code is valid. OCCT 8.0 made Select iterative and is not
affected, so the flag only applies to versions before 8.

GCC bug: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917
---
 pkgs/by-name/op/opencascade-occt/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index e01148ddb6ef..1629f28f83ef 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -60,7 +60,17 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withVtk vtk;
 
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-fpermissive" ]
+    # GCC 16 IPA-CP cloning miscompiles BRepClass3d_SClassifier::Perform, so classifying a point on an edge segfaults
+    # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127917
+    # OCCT 8 walks the tree iteratively and is not affected
+    ++ lib.optional (
+      stdenv.cc.isGNU
+      && lib.versionAtLeast stdenv.cc.version "16"
+      && lib.versionOlder finalAttrs.version "8"
+    ) "-fno-ipa-cp-clone"
+  );
   cmakeFlags = [
     (lib.cmakeBool "USE_RAPIDJSON" true)
     # Enable exception handling for release builds.
