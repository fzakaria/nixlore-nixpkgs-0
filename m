From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prettier{,-unwrapped}: extract wrapper
Date: Tue, 25 Aug 2026 03:15:06 +0000
Message-ID: <556296.patch.570c8e9f86d7@nixpkgs.nixlore.dev>
In-Reply-To: <556296@nixpkgs.nixlore.dev>
References: <556296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556296/commits/570c8e9f86d71f8a28538c08c4d2207ef0e36294
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/prettier-unwrapped/package.nix |  70 +-----------
 pkgs/by-name/pr/prettier/package.nix          | 102 ++++++++++++++++++
 2 files changed, 103 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/pr/prettier/package.nix

diff --git a/pkgs/by-name/pr/prettier-unwrapped/package.nix b/pkgs/by-name/pr/prettier-unwrapped/package.nix
index ba13d54fdc79..895f63aaa0e3 100644
--- a/pkgs/by-name/pr/prettier-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prettier-unwrapped/package.nix
@@ -10,71 +10,10 @@
   stdenv,
   versionCheckHook,
   yarn-berry,
-  plugins ? [ ],
 }:
 let
   pnpm = pnpm_11;
 
-  ## Blame NodeJS
-  exportRelativePathOf =
-    let
-      nodeExportAttrAddresses = [
-        [ "main" ]
-        [
-          "exports"
-          "."
-          "default"
-        ]
-        [
-          "exports"
-          "."
-        ]
-        [
-          "exports"
-          "default"
-        ]
-        [ "exports" ]
-      ];
-
-      recAttrByPath =
-        addresses: default: attrs:
-        if builtins.length addresses == 0 then
-          default
-        else
-          let
-            addressNext = builtins.head addresses;
-            addressesRemaning = lib.lists.drop 1 addresses;
-          in
-          lib.attrByPath addressNext (recAttrByPath addressesRemaning default attrs) attrs;
-    in
-    packageJsonAttrs:
-    recAttrByPath nodeExportAttrAddresses (builtins.head (
-      lib.attrByPath [ "prettier" "plugins" ] [ "null" ] packageJsonAttrs
-    )) packageJsonAttrs;
-
-  nodeEntryPointOf =
-    plugin:
-    let
-      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";
-
-      packageJsonAttrs = builtins.fromJSON (builtins.readFile "${pluginDir}/package.json");
-
-      exportPath = exportRelativePathOf packageJsonAttrs;
-
-      pathAbsoluteNaive = "${pluginDir}/${exportPath}";
-      pathAbsoluteFallback = "${pluginDir}/${exportPath}.js";
-    in
-    if builtins.pathExists pathAbsoluteNaive then
-      pathAbsoluteNaive
-    else if builtins.pathExists pathAbsoluteFallback then
-      pathAbsoluteFallback
-    else
-      lib.warn ''
-        ${plugin.pname}: error context, tried finding entry point under;
-        pathAbsoluteNaive -> ${pathAbsoluteNaive}
-        pathAbsoluteFallback -> ${pathAbsoluteFallback}
-      '' throw "${plugin.pname}: does not provide parse-able entry point";
-
   yarnHash = "sha256-OjJbhIVea5fnPWJsPynBYTPmPVZZz9gB/nHFmQJCAJc=";
 
   prettier-oxc-wasm-parser = stdenv.mkDerivation (finalAttrs: {
@@ -150,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     inherit (finalAttrs) src missingHashes;
     hash = yarnHash;
-
   };
 
   nativeBuildInputs = [
@@ -183,13 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeBinaryWrapper "${lib.getExe nodejs}" "$out/bin/prettier" \
       --add-flags "$out/lib/node_modules/prettier/bin/prettier.cjs"
-  ''
-  + lib.optionalString (builtins.length plugins > 0) ''
-    wrapProgram $out/bin/prettier --add-flags "${
-      builtins.concatStringsSep " " (lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins)
-    }";
-  ''
-  + ''
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
new file mode 100644
index 000000000000..c8bd8248f623
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  makeBinaryWrapper,
+  plugins ? [ ],
+  prettier-unwrapped,
+  symlinkJoin,
+}:
+let
+  ## Blame NodeJS
+  exportRelativePathOf =
+    let
+      nodeExportAttrAddresses = [
+        [ "main" ]
+        [
+          "exports"
+          "."
+          "default"
+        ]
+        [
+          "exports"
+          "."
+        ]
+        [
+          "exports"
+          "default"
+        ]
+        [ "exports" ]
+      ];
+
+      recAttrByPath =
+        addresses: default: attrs:
+        if builtins.length addresses == 0 then
+          default
+        else
+          let
+            addressNext = builtins.head addresses;
+            addressesRemaning = lib.lists.drop 1 addresses;
+          in
+          lib.attrByPath addressNext (recAttrByPath addressesRemaning default attrs) attrs;
+    in
+    packageJsonAttrs:
+    recAttrByPath nodeExportAttrAddresses (builtins.head (
+      lib.attrByPath [ "prettier" "plugins" ] [ "null" ] packageJsonAttrs
+    )) packageJsonAttrs;
+
+  nodeEntryPointOf =
+    plugin:
+    let
+      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.pname}";
+
+      packageJsonAttrs = builtins.fromJSON (builtins.readFile "${pluginDir}/package.json");
+
+      exportPath = exportRelativePathOf packageJsonAttrs;
+
+      pathAbsoluteNaive = "${pluginDir}/${exportPath}";
+      pathAbsoluteFallback = "${pluginDir}/${exportPath}.js";
+    in
+    if builtins.pathExists pathAbsoluteNaive then
+      pathAbsoluteNaive
+    else if builtins.pathExists pathAbsoluteFallback then
+      pathAbsoluteFallback
+    else
+      lib.warn ''
+        ${plugin.pname}: error context, tried finding entry point under;
+        pathAbsoluteNaive -> ${pathAbsoluteNaive}
+        pathAbsoluteFallback -> ${pathAbsoluteFallback}
+      '' throw "${plugin.pname}: does not provide parse-able entry point";
+in
+symlinkJoin {
+  pname = "prettier";
+  inherit (prettier-unwrapped) version;
+
+  paths = [
+    prettier-unwrapped
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postBuild = lib.optionalString (builtins.length plugins > 0) ''
+    wrapProgram $out/bin/prettier --add-flags "${
+      builtins.concatStringsSep " " (lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins)
+    }";
+  '';
+
+  passthru = {
+    unwrapped = prettier-unwrapped;
+  }
+  // prettier-unwrapped.passthru;
+
+  meta = {
+    inherit (prettier-unwrapped.meta)
+      changelog
+      description
+      homepage
+      license
+      mainProgram
+      maintainers
+      ;
+  };
+}
