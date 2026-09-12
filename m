From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkSaneConfig: use lib.extendMkDerivation
Date: Sat, 12 Sep 2026 18:08:27 +0000
Message-ID: <562658.patch.138137a37ab4@nixpkgs.nixlore.dev>
In-Reply-To: <562658@nixpkgs.nixlore.dev>
References: <562658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562658/commits/138137a37ab45ef181866c93d8963d43dfa19ec1
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/config.nix | 52 +++++++++++++---------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index 1d85bd850efb..aea0a2935f0e 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -1,10 +1,4 @@
 { lib, stdenv }:
-
-{
-  paths,
-  disabledDefaultBackends ? [ ],
-}:
-
 let
   installSanePath = path: ''
     if [ -e "${path}/lib/sane" ]; then
@@ -35,21 +29,37 @@ let
     sed -i 's/\b${backend}\b/# ${backend} disabled by nixos config/' $out/etc/sane.d/dll.conf
   '';
 in
-stdenv.mkDerivation {
-  name = "sane-config";
-  dontUnpack = true;
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "paths"
+    "disabledDefaultBackends"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      paths,
+      disabledDefaultBackends ? [ ],
+      ...
+    }:
+    {
+      name = "sane-config";
+      dontUnpack = true;
 
-  installPhase = ''
-    function symlink () {
-      local target=$1 linkname=$2
-      if [ -e "$linkname" ]; then
-        echo "warning: conflict for $linkname. Overriding $(readlink $linkname) with $target."
-      fi
-      ln -sfn "$target" "$linkname"
-    }
+      installPhase = ''
+        function symlink () {
+          local target=$1 linkname=$2
+          if [ -e "$linkname" ]; then
+            echo "warning: conflict for $linkname. Overriding $(readlink $linkname) with $target."
+          fi
+          ln -sfn "$target" "$linkname"
+        }
 
-    mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d $out/lib/sane
-  ''
-  + (lib.concatMapStrings installSanePath paths)
-  + (lib.concatMapStrings disableBackend disabledDefaultBackends);
+        mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d $out/lib/sane
+      ''
+      + (lib.concatMapStrings installSanePath paths)
+      + (lib.concatMapStrings disableBackend disabledDefaultBackends);
+    };
 }
