From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: cleanup
Date: Tue, 11 Nov 2025 00:03:32 +0000
Message-ID: <460508.patch.53df6993f193@nixpkgs.nixlore.dev>
In-Reply-To: <460508@nixpkgs.nixlore.dev>
References: <460508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460508/commits/53df6993f193fde7a78bd4f52961ed227bacd961
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes usage of mkYarnPackage, the package.json file, and updates the
updateScript to account for this.

Also just some simple modernization to go along with it.
---
 pkgs/tools/admin/meshcentral/default.nix | 48 ++++++++++++++----------
 pkgs/tools/admin/meshcentral/update.sh   |  1 -
 2 files changed, 28 insertions(+), 21 deletions(-)

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
index 5e2325a301fd..99585504abb7 100644
--- a/pkgs/tools/admin/meshcentral/default.nix
+++ b/pkgs/tools/admin/meshcentral/default.nix
@@ -1,55 +1,63 @@
 {
   lib,
   fetchzip,
+  stdenv,
   fetchYarnDeps,
-  yarn2nix-moretea,
   nodejs_20,
   dos2unix,
+  yarnConfigHook,
+  yarnInstallHook,
 }:
 
-yarn2nix-moretea.mkYarnPackage {
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshcentral";
   version = "1.1.54";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/meshcentral/-/meshcentral-1.1.54.tgz";
-    sha256 = "0p33bcf8n981mlkvds28y78cc7lsxpdlxcdbdqgk2ch6h04vyzcr";
+    hash = "sha256-mX2/CYAGMjEfbquxTtvtmh7G0PFI6LYnrQElixxbY1w=";
   };
 
+  # Tarball has CRLF line endings. This makes patching difficult, so let's convert them.
+  prePatch = ''
+    find . -name '*.js' -exec dos2unix {} +
+  '';
+
   patches = [
     ./fix-js-include-paths.patch
   ];
 
-  packageJSON = ./package.json;
-  yarnLock = ./yarn.lock;
+  postPatch = ''
+    cp ${./yarn.lock} ./yarn.lock
+    chmod u+w ./yarn.lock
+  '';
 
   offlineCache = fetchYarnDeps {
+    inherit (finalAttrs) postPatch;
     yarnLock = ./yarn.lock;
     hash = "sha256-t5lSKw6PX+mrQxYiglUsyWtqo0SGe3yYGFLA+bvCEPU=";
   };
 
-  # Tarball has CRLF line endings. This makes patching difficult, so let's convert them.
-  nativeBuildInputs = [ dos2unix ];
-  prePatch = ''
-    find . -name '*.js' -exec dos2unix {} +
-    ln -snf meshcentral.js bin/meshcentral
-  '';
+  nativeBuildInputs = [
+    dos2unix
+    yarnConfigHook
+    yarnInstallHook
+    nodejs_20
+  ];
 
   preFixup = ''
     mkdir -p $out/bin
-    chmod a+x $out/libexec/meshcentral/deps/meshcentral/meshcentral.js
-    sed -i '1i#!${nodejs_20}/bin/node' $out/libexec/meshcentral/deps/meshcentral/meshcentral.js
-    ln -s $out/libexec/meshcentral/deps/meshcentral/meshcentral.js $out/bin/meshcentral
+    chmod a+x $out/lib/node_modules/meshcentral/meshcentral.js
+    patchShebangs $out/lib/node_modules/meshcentral/meshcentral.js
   '';
 
-  publishBinsFor = [ ];
-
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Computer management web app";
     homepage = "https://meshcentral.com/";
-    maintainers = with maintainers; [ ma27 ];
-    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ ma27 ];
+    license = lib.licenses.asl20;
     mainProgram = "meshcentral";
   };
-}
+})
diff --git a/pkgs/tools/admin/meshcentral/update.sh b/pkgs/tools/admin/meshcentral/update.sh
index c8a5898e29c7..24f24053db4c 100755
--- a/pkgs/tools/admin/meshcentral/update.sh
+++ b/pkgs/tools/admin/meshcentral/update.sh
@@ -38,7 +38,6 @@ awk <meshcentral.js "
 # yarn.lock/yarn.nix
 yarn install --ignore-scripts
 
-cp package.json "$expr_dir"
 cp yarn.lock "$expr_dir/yarn.lock"
 
 cd "$expr_dir/../../../.."
