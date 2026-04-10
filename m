From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meteor: 2.7.3 -> 3.4
Date: Fri, 10 Apr 2026 11:15:47 +0000
Message-ID: <508579.patch.7ee18fd77a4a@nixpkgs.nixlore.dev>
In-Reply-To: <508579@nixpkgs.nixlore.dev>
References: <508579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508579/commits/7ee18fd77a4ace0d76520ac2e9c1d104d87d8176
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/meteor/meteor/compare/release-2.7.3...release-3.4
---
 pkgs/by-name/me/meteor/main.patch  | 22 +++++++----------
 pkgs/by-name/me/meteor/package.nix | 38 +++++++++++++++++++-----------
 2 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/me/meteor/main.patch b/pkgs/by-name/me/meteor/main.patch
index 3282c91abac8..7390302466a8 100644
--- a/pkgs/by-name/me/meteor/main.patch
+++ b/pkgs/by-name/me/meteor/main.patch
@@ -1,10 +1,10 @@
 diff --git a/tools/cli/main.js b/tools/cli/main.js
-index 84f94bc..4fbda17 100644
+index 03a9633..86f37ec 100644
 --- a/tools/cli/main.js
 +++ b/tools/cli/main.js
-@@ -554,6 +554,44 @@
-     }).await());
-   } // Now exec; we're not coming back.
+@@ -530,6 +530,45 @@ var oldSpringboard = async function (toolsVersion) {
+   // process, so that the springboarded process can reestablish it.
+   await catalog.official.closePermanently();
  
 +  // BEGIN HACK
 +  // patch shebang:
@@ -44,13 +44,7 @@ index 84f94bc..4fbda17 100644
 +  patchelf("mongodb", "bin", "mongo");
 +  patchelf("mongodb", "bin", "mongod");
 +  // END HACK
-
-   require('kexec')(executable, newArgv);
-
-@@ -1485,4 +1523,4 @@
-
-   process.exit(ret);
- }).run();
--//# sourceMappingURL=main.js.map
-\ No newline at end of file
-+//# sourceMappingURL=main.js.map
++
+   // Now exec; we're not coming back.
+   require('kexec')(cmd, newArgv);
+   throw Error('exec failed?');
\ No newline at end of file
diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index cb31439a7830..c1cce0af1503 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -5,23 +5,28 @@
   zlib,
   curl,
   xz,
+  openssl,
   patchelf,
   runtimeShell,
 }:
 
 let
-  version = "2.7.3";
+  version = "3.4";
 
   inherit (stdenv.hostPlatform) system;
 
   srcs = {
     x86_64-linux = fetchurl {
-      url = "https://static-meteor.netdna-ssl.com/packages-bootstrap/${version}/meteor-bootstrap-os.linux.x86_64.tar.gz";
-      sha256 = "sha256-ovsE7jUJIKf96WEoITXECUlPo+o1tEKvHzCc7Xgj614=";
+      url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.linux.x86_64.tar.gz";
+      hash = "sha256-tzzRN9UAH7+BM3fs76U5H20vD0LGMpdrMDDiJtchgEg=";
     };
     x86_64-darwin = fetchurl {
-      url = "https://static-meteor.netdna-ssl.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.x86_64.tar.gz";
-      sha256 = "11206dbda50a680fdab7044def7ea68ea8f4a9bca948ca56df91fe1392b2ac16";
+      url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.x86_64.tar.gz";
+      hash = "sha256-Z9Had9hscEjxHch19KCYUTqN4OikYLfz1tqEpyxw2Y8=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://static.meteor.com/packages-bootstrap/${version}/meteor-bootstrap-os.osx.arm64.tar.gz";
+      hash = "sha256-AT7njZTgf/WTHlvLEbF3dXKNoqyqHy8KloBQ4gsbPuM=";
     };
   };
 in
@@ -67,23 +72,27 @@ stdenv.mkDerivation {
     chmod +x $out/bin/meteor
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+  postFixup = ''
+    # Remove dangling symlinks
+    find $out -xtype l -ls -exec rm {} \;
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     # Patch Meteor to dynamically fixup shebangs and ELF metadata where
     # necessary.
     pushd $out
     patch -p1 < ${./main.patch}
     popd
     substituteInPlace $out/tools/cli/main.js \
-      --replace "@INTERPRETER@" "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --replace "@RPATH@" "${
+      --replace-fail "@INTERPRETER@" "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --replace-fail "@RPATH@" "${
         lib.makeLibraryPath [
-          stdenv.cc.cc
-          zlib
           curl
+          stdenv.cc.cc
           xz
+          zlib
         ]
       }" \
-      --replace "@PATCHELF@" "${patchelf}/bin/patchelf"
+      --replace-fail "@PATCHELF@" "${patchelf}/bin/patchelf"
 
     # Patch node.
     patchelf \
@@ -92,15 +101,16 @@ stdenv.mkDerivation {
       $out/dev_bundle/bin/node
 
     # Patch mongo.
-    for p in $out/dev_bundle/mongodb/bin/mongo{,d}; do
+    for p in $out/dev_bundle/mongodb/bin/mongo{d,s}; do
       patchelf \
         --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
         --set-rpath "$(patchelf --print-rpath $p):${
           lib.makeLibraryPath [
-            stdenv.cc.cc
-            zlib
             curl
+            openssl
+            stdenv.cc.cc
             xz
+            zlib
           ]
         }" \
         $p
