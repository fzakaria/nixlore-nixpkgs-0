From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiki-js: build from source
Date: Tue, 23 Sep 2025 13:14:05 +0000
Message-ID: <445539.patch.7915efb9daea@nixpkgs.nixlore.dev>
In-Reply-To: <445539@nixpkgs.nixlore.dev>
References: <445539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445539/commits/7915efb9daea8e8917771ea564620a63c855ee39
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wiki-js.nix | 22 +++---
 pkgs/by-name/wi/wiki-js/package.nix         | 84 ++++++++++++++-------
 pkgs/by-name/wi/wiki-js/update.sh           | 13 ----
 3 files changed, 71 insertions(+), 48 deletions(-)
 delete mode 100755 pkgs/by-name/wi/wiki-js/update.sh

diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index f313804a6d28..a98dbbbdf277 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -9,6 +9,7 @@ with lib;
 
 let
   cfg = config.services.wiki-js;
+  opt = options.services.wiki-js;
 
   format = pkgs.formats.json { };
 
@@ -56,6 +57,14 @@ in
             '';
           };
 
+          dataPath = mkOption {
+            type = lib.types.path;
+            default = "/var/lib/${cfg.stateDirectoryName}/data";
+            defaultText = lib.literalExpression ''
+              "/var/lib/''${config.${opt.stateDirectoryName}}/data"
+            '';
+          };
+
           db = {
             type = mkOption {
               default = "postgres";
@@ -131,6 +140,8 @@ in
       documentation = [ "https://docs.requarks.io/" ];
       wantedBy = [ "multi-user.target" ];
 
+      environment.CONFIG_FILE = configFile;
+
       path = with pkgs; [
         # Needed for git storage.
         git
@@ -138,20 +149,13 @@ in
         openssh
       ];
 
-      preStart = ''
-        ln -sf ${configFile} /var/lib/${cfg.stateDirectoryName}/config.yml
-        ln -sf ${pkgs.wiki-js}/server /var/lib/${cfg.stateDirectoryName}
-        ln -sf ${pkgs.wiki-js}/assets /var/lib/${cfg.stateDirectoryName}
-        ln -sf ${pkgs.wiki-js}/package.json /var/lib/${cfg.stateDirectoryName}/package.json
-      '';
-
       serviceConfig = {
         EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
         StateDirectory = cfg.stateDirectoryName;
-        WorkingDirectory = "/var/lib/${cfg.stateDirectoryName}";
+        WorkingDirectory = "${pkgs.wiki-js}/lib/node_modules/wiki";
         DynamicUser = true;
         PrivateTmp = true;
-        ExecStart = "${pkgs.nodejs_20}/bin/node ${pkgs.wiki-js}/server";
+        ExecStart = lib.getExe pkgs.wiki-js;
       };
     };
   };
diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index 159ecabc0a2d..1c993ede61fd 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -1,49 +1,81 @@
 {
-  stdenv,
-  fetchurl,
   lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  jq,
   nixosTests,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+let
+  packageBin = builtins.toJSON {
+    bin.wiki-js = "server";
+  };
+  extractFilesPackageFix = builtins.toJSON {
+    exports = {
+      "./public/extractFiles" = "./public/extractFiles.js";
+      "./public/isExtractableFile" = "./public/isExtractableFile.js";
+      "./public/ReactNativeFile" = "./public/ReactNativeFile.js";
+    };
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js";
   version = "2.5.308";
 
-  src = fetchurl {
-    url = "https://github.com/Requarks/wiki/releases/download/v${version}/${pname}.tar.gz";
-    sha256 = "sha256-DvMkzGET5UcnmWcBmhiFk4MictkE3LYa621QWxBu190=";
+  src = fetchFromGitHub {
+    owner = "requarks";
+    repo = "wiki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WD5R9ujoUR5K1p460tuFp/ZKvJxNSh0/B/S7R2VV5hI=";
   };
 
-  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
-  # Unpacking into the parent directory would also copy `env-vars` into `$out`
-  # in the `installPhase` which ultimately means that the package retains
-  # references to build tools and the tarball.
-  preUnpack = ''
-    mkdir source
-    cd source
-  '';
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-iFQXQV0uqIi2MfSNOHwY8YvBSb9mMGEY8bZ5CzGbiqE=";
+  };
 
-  sourceRoot = ".";
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+    jq
+  ];
 
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
+  # As so often with node projects, this ends up taking ages for no benefit in size.
+  dontStrip = true;
 
-    mkdir $out
-    cp -r . $out
+  # The yarnInstallHook takes care of wrapping for us, but only if package.json defines binaries.
+  preInstall = ''
+    mv package.json{,.orig}
+    jq '. + ${packageBin}' package.json.orig > package.json
+  '';
 
-    runHook postInstall
+  # See https://github.com/requarks/wiki/discussions/5113
+  postFixup = ''
+    pushd $out/lib/node_modules/wiki/node_modules/extract-files
+    mv package.json{,.orig}
+    jq '. * ${extractFilesPackageFix}' package.json.orig > package.json
+    popd
   '';
 
   passthru = {
     tests = { inherit (nixosTests) wiki-js; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://js.wiki/";
     description = "Modern and powerful wiki app built on Node.js";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ ];
+    mainProgram = "wiki-js";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ niklaskorz ];
   };
-}
+})
diff --git a/pkgs/by-name/wi/wiki-js/update.sh b/pkgs/by-name/wi/wiki-js/update.sh
deleted file mode 100755
index 63015800e691..000000000000
--- a/pkgs/by-name/wi/wiki-js/update.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl common-updater-scripts
-
-oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion wiki-js" | tr -d '"')"
-latestTag="$(git ls-remote --tags --sort="v:refname" https://github.com/Requarks/wiki.git | tail -1 | awk '{ print $2 }' | sed -E "s,^refs/tags/v(.*)$,\1,")"
-
-targetVersion="${1:-$latestTag}"
-if [ ! "${oldVersion}" = "${targetVersion}" ]; then
-  update-source-version wiki-js "${targetVersion}"
-  nix-build -A wiki-js
-else
-  echo "wiki-js is already up-to-date"
-fi
