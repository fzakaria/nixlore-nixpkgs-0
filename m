From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildNextcloudApp: init
Date: Sun, 14 Sep 2025 13:49:14 +0000
Message-ID: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910/commits/dbc8bbd921c2b75261321e1204e1fd4cb887fa47
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud/build-nextcloud-app.nix         | 165 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 167 insertions(+)
 create mode 100644 pkgs/build-support/nextcloud/build-nextcloud-app.nix

diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
new file mode 100644
index 000000000000..36c4eff123b0
--- /dev/null
+++ b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
@@ -0,0 +1,165 @@
+{
+  lib,
+  stdenvNoCC,
+  buildNpmPackage,
+  php,
+}:
+{
+  pname,
+  version,
+  src,
+  license,
+  changelog,
+  description,
+  homepage,
+  npmDepsHash ? null,
+  vendorHash ? null,
+  npmPostPatch ? "",
+  npmNativeBuildInputs ? [ ],
+  npmBuildInputs ? [ ],
+  extraFiles ? [ ],
+}:
+let
+  npmAssets =
+    if npmDepsHash != null then
+      buildNpmPackage (
+        {
+          inherit
+            version
+            src
+            ;
+          pname = "${pname}-npm";
+
+          postPatch = ''
+            rm -f Makefile
+            ${npmPostPatch}
+          '';
+
+          makeCacheWritable = true;
+          PUPPETEER_SKIP_DOWNLOAD = 1;
+          CYPRESS_INSTALL_BINARY = 0;
+          nativeBuildInputs = npmNativeBuildInputs;
+          buildInputs = npmBuildInputs;
+          npmFlags = [ "--legacy-peer-deps" ];
+
+          installPhase = ''
+            mkdir $out
+            for dir in css js; do
+              if [ -d $dir ]; then
+                cp -r $dir $out
+              fi
+            done
+          '';
+        }
+        // lib.optionalAttrs (npmDepsHash != null) { inherit npmDepsHash; }
+      )
+    else
+      # An app might ship some Javascript/CSS without npm, but then these are the source files and not compiled ones.
+      stdenvNoCC.mkDerivation {
+        inherit version src;
+        pname = "${pname}-direct";
+
+        postPatch = ''
+          rm -f Makefile
+        '';
+
+        installPhase = ''
+          mkdir $out
+          for dir in css js; do
+            if [ -d $dir ]; then
+              cp -r $dir $out
+            fi
+          done
+        '';
+      };
+  composerAssets =
+    if vendorHash != null then
+      php.mkComposerVendor {
+        inherit
+          version
+          src
+          vendorHash
+          ;
+        pname = "${pname}-composer";
+
+        postPatch = ''
+          rm -f Makefile
+        '';
+
+        composerNoDev = true;
+        composerNoPlugins = true;
+        composerNoScripts = true;
+        composerStrictValidation = false;
+        strictDeps = true;
+
+        postBuild = ''
+          rm -rf vendor/bin
+        '';
+      }
+    else
+      null;
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version src;
+
+  postPatch = ''
+    rm -rf Makefile js l10n/.gitkeep
+  '';
+
+  buildPhase = ''
+    for dir in js css; do
+      if [ -d ${npmAssets}/$dir ]; then
+        cp -r ${npmAssets}/$dir .
+        chmod a+rw -R $dir
+      fi
+    done
+
+    ${lib.optionalString (composerAssets != null) ''
+      if [ -d ${composerAssets}/vendor ]; then
+        cp -r ${composerAssets}/vendor .
+        chmod a+rw -R vendor
+      fi
+    ''}
+
+    if [ -f .nextcloudignore ]; then
+      cat .nextcloudignore | xargs -I {} rm -rf "$(pwd)/{}"
+    fi
+  '';
+
+  installPhase = ''
+    mkdir $out
+
+    cp -r {appinfo,lib} $out
+    cp openapi*.json $out || true
+    ${lib.concatStringsSep "\n" (
+      map
+        (entry: ''
+          if [ -e ${entry} ]; then
+            cp -r ${entry} $out
+          fi
+        '')
+        [
+          "3rdparty"
+          "ajax"
+          "img"
+          "l10n"
+          "templates"
+          "js"
+          "css"
+          "vendor"
+        ]
+    )}
+    ${lib.concatStringsSep "\n" (map (entry: "cp -r ${entry} $out") extraFiles)}
+  '';
+
+  meta = {
+    inherit
+      license
+      changelog
+      description
+      homepage
+      ;
+    teams = [ lib.teams.nextcloud ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4aff2c96127a..d910f0bc72c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -578,6 +578,8 @@ with pkgs;
 
   fetchNextcloudApp = callPackage ../build-support/nextcloud/fetchnextcloudapp { };
 
+  buildNextcloudApp = callPackage ../build-support/nextcloud/build-nextcloud-app.nix { };
+
   # `fetchurl' downloads a file from the network.
   fetchurl =
     if stdenv.buildPlatform != stdenv.hostPlatform then
