From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-idea: Fix profiler attach not working
Date: Thu, 27 Aug 2026 01:53:16 +0000
Message-ID: <556887.patch.5ce5a80266b2@nixpkgs.nixlore.dev>
In-Reply-To: <556887@nixpkgs.nixlore.dev>
References: <556887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556887/commits/5ce5a80266b2fe47cbe1d2bdac2f4a6bc38e5805
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #556868.
---
 pkgs/by-name/in/intellij-idea/package.nix | 34 +++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 1aa174138f8c..2c113f0f9759 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -1,7 +1,9 @@
 {
   # keep-sorted start
+  autoPatchelfHook,
   fetchurl,
   fsnotifier,
+  jdk25_headless,
   jetbrains,
   jetbrains-libdbm,
   lib,
@@ -15,8 +17,13 @@
 let
   inherit (stdenv.hostPlatform) system;
   versionInfo = lib.importJSON ./version.json;
+
+  profilerBinaryDirNames = {
+    x86_64-linux = "linux";
+    aarch64-linux = "linux-aarch64";
+  };
 in
-jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct (finalAttrs: {
   inherit jetbrains-libdbm fsnotifier;
   inherit (versionInfo) version buildNumber;
 
@@ -41,6 +48,10 @@ jetbrains.mkJetBrainsProduct {
     ''--set M2 "${maven}/maven/bin"''
   ];
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    jdk25_headless
+    autoPatchelfHook
+  ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     # keep-sorted start
     lldb
@@ -48,6 +59,25 @@ jetbrains.mkJetBrainsProduct {
     # keep-sorted end
   ];
 
+  profilerBinaryDirName = profilerBinaryDirNames.${stdenv.hostPlatform.system} or "";
+  postFixup = ''
+    if [[ -n "$profilerBinaryDirName" ]]; then
+      echo "Unpacking intellij.profiler.asyncOne.jar"
+      jar --extract --file $out/${finalAttrs.pname}/plugins/profiler-asyncOne-plugin/lib/modules/intellij.profiler.asyncOne.jar -C profilerJarContents
+
+      pushd profilerJarContents
+
+      echo "Patching jattach"
+      autoPatchelf binaries/$profilerBinaryDirName/jattach
+      echo "Repacking jar"
+      jar --create --file $out/${finalAttrs.pname}/plugins/profiler-asyncOne-plugin/lib/modules/intellij.profiler.asyncOne.jar *
+
+      popd
+
+      rm -r profilerJarContents
+    fi
+  '';
+
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
   meta = {
     homepage = "https://www.jetbrains.com/idea/";
@@ -68,4 +98,4 @@ jetbrains.mkJetBrainsProduct {
       else
         [ lib.sourceTypes.binaryBytecode ];
   };
-}
+})
