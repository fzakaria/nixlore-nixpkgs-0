From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Mon, 29 Jun 2026 10:19:58 +0000
Message-ID: <536604.patch.a6a6e5518c49@nixpkgs.nixlore.dev>
In-Reply-To: <536604@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604/commits/a6a6e5518c49dcd106993ba022f75a1ff5aa13f4
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shells/fish/plugins/build-fish-plugin.nix | 123 ++++++++----------
 1 file changed, 56 insertions(+), 67 deletions(-)

diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
index ce8b99cca1af..70597c2441ee 100644
--- a/pkgs/shells/fish/plugins/build-fish-plugin.nix
+++ b/pkgs/shells/fish/plugins/build-fish-plugin.nix
@@ -4,83 +4,72 @@
   writeScript,
   wrapFish,
 }:
-
-attrs@{
-  pname,
-  version,
-  src,
-
-  name ? "fishplugin-${pname}-${version}",
-  unpackPhase ? "",
-  configurePhase ? ":",
-  buildPhase ? ":",
-  preInstall ? "",
-  postInstall ? "",
-
-  nativeCheckInputs ? [ ],
-  # plugin packages to add to the vendor paths of the test fish shell
-  checkPlugins ? [ ],
-  # vendor directories to add to the function path of the test fish shell
-  checkFunctionDirs ? [ ],
-  # test script to be executed in a fish shell
-  checkPhase ? "",
-  doCheck ? checkPhase != "",
-
-  ...
-}:
-
-let
-  # Do not pass attributes that are only relevant to buildFishPlugin to mkDerivation.
-  drvAttrs = removeAttrs attrs [
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
     "checkPlugins"
     "checkFunctionDirs"
   ];
-in
+  extendDrvArgs =
+    finalAttrs:
+    {
+      name ? "fishplugin-${finalAttrs.pname}-${finalAttrs.version}",
+      unpackPhase ? "",
+      configurePhase ? ":",
+      buildPhase ? ":",
+
+      nativeCheckInputs ? [ ],
+      # plugin packages to add to the vendor paths of the test fish shell
+      checkPlugins ? [ ],
+      # vendor directories to add to the function path of the test fish shell
+      checkFunctionDirs ? [ ],
+      # test script to be executed in a fish shell
+      checkPhase ? "",
+      doCheck ? checkPhase != "",
 
-stdenv.mkDerivation (
-  drvAttrs
-  // {
-    inherit name;
-    inherit unpackPhase configurePhase buildPhase;
+      ...
+    }:
+    {
+      inherit name;
+      inherit unpackPhase configurePhase buildPhase;
 
-    inherit preInstall postInstall;
-    installPhase = ''
-      runHook preInstall
+      installPhase = ''
+        runHook preInstall
 
-      (
-        install_vendor_files() {
-          source="$1"
-          target="$out/share/fish/vendor_$2.d"
+        (
+          install_vendor_files() {
+            source="$1"
+            target="$out/share/fish/vendor_$2.d"
 
-          # Check if any .fish file exists in $source
-          [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
+            # Check if any .fish file exists in $source
+            [ -n "$(shopt -s nullglob; echo $source/*.fish)" ] || return 0
 
-          mkdir -p $target
-          cp $source/*.fish "$target/"
-        }
+            mkdir -p $target
+            cp $source/*.fish "$target/"
+          }
 
-        install_vendor_files completions completions
-        install_vendor_files functions functions
-        install_vendor_files conf conf
-        install_vendor_files conf.d conf
-      )
+          install_vendor_files completions completions
+          install_vendor_files functions functions
+          install_vendor_files conf conf
+          install_vendor_files conf.d conf
+        )
 
-      runHook postInstall
-    '';
+        runHook postInstall
+      '';
 
-    inherit doCheck;
+      inherit doCheck;
 
-    nativeCheckInputs = [
-      (wrapFish {
-        pluginPkgs = checkPlugins;
-        functionDirs = checkFunctionDirs;
-      })
-    ]
-    ++ nativeCheckInputs;
+      nativeCheckInputs = [
+        (wrapFish {
+          pluginPkgs = checkPlugins;
+          functionDirs = checkFunctionDirs;
+        })
+      ]
+      ++ nativeCheckInputs;
 
-    checkPhase = ''
-      export HOME=$(mktemp -d)  # fish wants a writable home
-      fish "${writeScript "${name}-test" checkPhase}"
-    '';
-  }
-)
+      checkPhase = ''
+        export HOME=$(mktemp -d)  # fish wants a writable home
+        fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
+      '';
+    };
+}
