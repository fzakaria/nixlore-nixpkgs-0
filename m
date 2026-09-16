From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml-solo5: 1.3.3 -> 1.3.4
Date: Wed, 16 Sep 2026 11:34:18 +0000
Message-ID: <563854.patch.acb34eea2c7d@nixpkgs.nixlore.dev>
In-Reply-To: <563854@nixpkgs.nixlore.dev>
References: <563854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563854/commits/acb34eea2c7d6da07829bb14d6a9ccb8fa315016
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-solo5/default.nix     | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
index 83913643d8f7..51e330cd4141 100644
--- a/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-solo5/default.nix
@@ -17,20 +17,24 @@
       throw "ocaml-solo5 does not support ${stdenv.targetPlatform.system}",
 }:
 
-assert lib.asserts.assertOneOf "ocaml-solo5's ocaml version" ocaml.version [
-  "5.4.1"
-  "5.5.0"
-];
+let
+  # check upstream patches/<name> directory names
+  allowlisted = [ "5.5" ];
+  entry =
+    if lib.elem ocaml.version allowlisted then ocaml.version else lib.versions.majorMinor ocaml.version;
+in
+
+assert lib.asserts.assertOneOf "ocaml-solo5's ocaml version" entry allowlisted;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml-solo5";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "mirage";
     repo = "ocaml-solo5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/xUF98MPhjv9yRWoRDx2uIkCr2Furz1qUJexIxnHhI4=";
+    hash = "sha256-ZbJoh3HHjD7XNvGK1Ehdu/uEoPFtRgVNNz8vtT7zaXI=";
   };
 
   strictDeps = true;
@@ -52,12 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     mkdir ocaml
     tar xf ${ocaml.src} -C ocaml --strip-components=1
-    version=$(head -n1 ocaml/VERSION)
-    if test -d "patches/$version"; then
-      for p in "patches/$version"/*; do
-        patch -d ocaml -p1 < "$p"
-      done
-    fi
+    for p in patches/${entry}/*; do
+      patch -d ocaml -p1 < "$p"
+    done
   '';
 
   # stdenv exports these environment variables
