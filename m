From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] openrct2: enable tests
Date: Thu, 05 Nov 2026 19:45:22 +0000
Message-ID: <583759.patch.c9a41dcb44df@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/c9a41dcb44df8a8e4eacdf4fbdf73e5b1b324fb4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 45 +++++++++++++++++++++-------
 pkgs/by-name/op/openrct2/update.sh   |  1 +
 2 files changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index d095f2451921..43415e643088 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -10,6 +10,7 @@
   flac,
   fontconfig,
   freetype,
+  gtest,
   icu,
   innoextract,
   libGL,
@@ -24,6 +25,7 @@
   pkg-config,
   unzip,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   zlib,
   zstd,
   # Paths to RCT1 and RCT2 installs can be specified to have them added as a wrapped argument
@@ -118,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "DOWNLOAD_OPENMUSIC" false)
     (lib.cmakeBool "DOWNLOAD_OPENSFX" false)
     (lib.cmakeBool "DOWNLOAD_TITLE_SEQUENCES" false)
+    (lib.cmakeBool "DOWNLOAD_REPLAYS" false)
+    (lib.cmakeBool "WITH_TESTS" finalAttrs.doCheck)
     (lib.cmakeBool "DISABLE_DISCORD_RPC" (!withDiscordRpc))
     (lib.cmakeBool "DISABLE_VERSION_CHECKER" true)
   ]
@@ -137,6 +141,27 @@ stdenv.mkDerivation (finalAttrs: {
       )
     );
 
+  doCheck = stdenv.hostPlatform.isLinux;
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+  checkInputs = [
+    gtest
+  ];
+  preCheck = ''
+    mkdir -p data testdata/replays
+    cp -r ../data/. *.dat data/
+    unzip -q -o ${finalAttrs.assets.replays} -d testdata/replays
+  '';
+  postCheck = ''
+    rm -r data testdata/replays
+  '';
+  enableParallelChecking = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   postInstall =
     if stdenv.hostPlatform.isDarwin then
       ''
@@ -162,16 +187,6 @@ stdenv.mkDerivation (finalAttrs: {
           ) "--add-flag ${lib.escapeShellArg "--rct2-data-path=${rct2Path}"}"}
       '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  objectsVersion = "1.8.0";
-  openmusicVersion = "1.6.1";
-  opensfxVersion = "1.0.6";
-  titleSequencesVersion = "0.5.6";
-
   assets = {
     objects = fetchurl {
       url = "https://github.com/OpenRCT2/objects/releases/download/v${finalAttrs.objectsVersion}/objects.zip";
@@ -185,12 +200,22 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/OpenRCT2/OpenSoundEffects/releases/download/v${finalAttrs.opensfxVersion}/opensound.zip";
       hash = "sha256-BrkPPhnCFnUt9EHVUbJqnj4bp3Vb3SECUEtzv5k2CL4=";
     };
+    replays = fetchurl {
+      url = "https://github.com/OpenRCT2/replays/releases/download/v${finalAttrs.replaysVersion}/replays.zip";
+      hash = "sha256-wyyT/qR5xh6Mz596/glUFoCmODNg85zWdCDCTX9zlJA=";
+    };
     title-sequences = fetchurl {
       url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${finalAttrs.titleSequencesVersion}/title-sequences.zip";
       hash = "sha256-N6womFuvGDuuJ69ycQYTWV9oPcJIksBZiftr/QFr210=";
     };
   };
 
+  objectsVersion = "1.8.0";
+  openmusicVersion = "1.6.1";
+  opensfxVersion = "1.0.6";
+  replaysVersion = "0.0.97";
+  titleSequencesVersion = "0.5.6";
+
   postUnpack = ''
     export OPENRCT2_ASSETS_DIR=$sourceRoot/${if stdenv.hostPlatform.isDarwin then "build" else "data"}
     mkdir -p $OPENRCT2_ASSETS_DIR/{object,sequence}
diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
index 65cec5ef901f..98f7bd8e712e 100755
--- a/pkgs/by-name/op/openrct2/update.sh
+++ b/pkgs/by-name/op/openrct2/update.sh
@@ -23,6 +23,7 @@ declare -A version_vars=(
   [openmusic]=openmusicVersion
   [opensfx]=opensfxVersion
   [title-sequences]=titleSequencesVersion
+  [replays]=replaysVersion
 )
 
 for asset in "${!version_vars[@]}"; do
