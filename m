From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg-323: add build options
Date: Fri, 30 Jan 2026 04:46:46 +0000
Message-ID: <485228.patch.03f3264d9710@nixpkgs.nixlore.dev>
In-Reply-To: <485228@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228/commits/03f3264d97105af42bd78389aad31c3f4606a8a7
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg-323/package.nix | 67 ++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 4bc66659bc2f..46db9592a5b8 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   alsa-lib,
@@ -15,8 +16,21 @@
   libXinerama,
   libXrandr,
   libXtst,
+
+  buildVST3 ? true,
+  buildCLAP ? true,
+  buildAU ? stdenv.hostPlatform.isDarwin,
+  buildLV2 ? stdenv.hostPlatform.isLinux,
 }:
 
+let
+  formats = lib.concatStringsSep " " [
+    (lib.optionalString buildVST3 "VST3")
+    (lib.optionalString buildLV2 "LV2")
+    (lib.optionalString buildAU "AU")
+  ];
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "SG-323";
   version = "1.1.0";
@@ -29,6 +43,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-yAC4YQt8f5kQ03ECAxvoM9wcqna98F4XKcwUQg6l4E0=";
   };
 
+  patches = [
+    # Adds BUILD_CLAP option
+    (fetchpatch {
+      url = "https://github.com/greyboxaudio/SG-323/pull/26.patch";
+      hash = "sha256-k1KY6elA6sajVLgI2omW9LpMdB5RtKA4NsE/G/b/SdM=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "FORMATS VST3 AAX AU LV2" "FORMATS ${formats}"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -50,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_CLAP" buildCLAP)
+  ];
+
   enableParallelBuilding = true;
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux (toString [
@@ -75,23 +106,25 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       runHook preInstall
 
-    ''
-    + (
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          mkdir -p ${auDir}
-          cp -r "SG323_artefacts/Release/AU/SG-323.component" ${auDir}
-        ''
-      else
-        ''
-          mkdir -p $out/lib/lv2
-          cp -r "SG323_artefacts/Release/LV2/SG-323.lv2" $out/lib/lv2
-        ''
-    )
-    + ''
-      mkdir -p ${vst3Dir} ${clapDir}
-      mv SG323_artefacts/Release/VST3/* ${vst3Dir}
-      mv SG323_artefacts/Release/CLAP/* ${clapDir}
+      ${lib.optionalString buildAU ''
+        mkdir -p ${auDir}
+        cp -r "SG323_artefacts/Release/AU/SG-323.component" ${auDir}
+      ''}
+
+      ${lib.optionalString buildLV2 ''
+        mkdir -p $out/lib/lv2
+        cp -r "SG323_artefacts/Release/LV2/SG-323.lv2" $out/lib/lv2
+      ''}
+
+      ${lib.optionalString buildVST3 ''
+        mkdir -p ${vst3Dir}
+        mv SG323_artefacts/Release/VST3/* ${vst3Dir}
+      ''}
+
+      ${lib.optionalString buildCLAP ''
+        mkdir -p ${clapDir}
+        mv SG323_artefacts/Release/CLAP/* ${clapDir}
+      ''}
 
       runHook postInstall
     '';
