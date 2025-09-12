From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.objectbox_flutter_libs: fix objectbox-c source
Date: Fri, 12 Sep 2025 08:11:31 +0000
Message-ID: <442299.patch.d424f41292be@nixpkgs.nixlore.dev>
In-Reply-To: <442299@nixpkgs.nixlore.dev>
References: <442299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442299/commits/d424f41292bef0e0c05b2c325daaa51995a4af97
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../objectbox_flutter_libs/default.nix                | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
index cbd03afece1a..3a09565f824c 100644
--- a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
@@ -18,11 +18,12 @@ let
     aarch64-linux = "aarch64";
   };
 
-  objectbox-sync = fetchzip {
-    url = "https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-sync-linux-${arch}.tar.gz";
+  objectbox-c = fetchzip {
+    name = "objectbox-linux-4.0.2";
+    url = "https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-linux-${arch}.tar.gz";
     hash = selectSystem {
-      x86_64-linux = "sha256-VXTuCYg0ZItK+lAs7xkNlxO0rUPnbRZOP5RAXbcRyjM=";
-      aarch64-linux = "sha256-kNlrBRR/qDEhdU34f4eDQLgYkYAIfFC8/of4rgL+m6k=";
+      x86_64-linux = "sha256-v51/m+v/FjryZuJphVb35jKgQk6DtEu+uHEzUzmeKMo=";
+      aarch64-linux = "sha256-trpF71hpJA6+DFQ3cTKOyyjtLKf8aFHf6JWb6Jxm4eo=";
     };
     stripRoot = false;
     meta.license = lib.licenses.unfree; # the release tarball has a proprietary shared library
@@ -35,7 +36,7 @@ stdenv.mkDerivation {
 
   patches = [
     (replaceVars ./CMakeLists.patch {
-      OBJECTBOX_SHARED_LIBRARY = "${objectbox-sync}/lib/libobjectbox.so";
+      OBJECTBOX_SHARED_LIBRARY = "${objectbox-c}/lib/libobjectbox.so";
     })
   ];
 
