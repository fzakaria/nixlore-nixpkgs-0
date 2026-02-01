From: "bahrom04" <magdiyevbahrom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] e-imzo: fix missing libudev
Date: Sun, 01 Feb 2026 07:40:36 +0000
Message-ID: <485860.patch.d9c3051cb698@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/d9c3051cb698d39592a057d28f86b118a49ed79b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo/package.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index 4802be75b48e..f90dc548ffd0 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -3,21 +3,10 @@
   stdenvNoCC,
   fetchurl,
   jre8,
-  curl,
-  ccid,
   pcsclite,
-  pcsc-tools,
-  writeShellScript,
+  udev,
+  makeWrapper,
 }:
-let
-  exec = writeShellScript "e-imzo" ''
-    cd "$(dirname "$0")/../lib/e-imzo"
-
-    ${jre8}/bin/java -Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.${stdenvNoCC.hostPlatform.extensions.sharedLibrary} -jar E-IMZO.jar
-
-    exit 0
-  '';
-in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "e-imzo";
   version = "5.00";
@@ -27,6 +16,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-jPAZu98prkC4NQlfA8/kJuw9qdCrSSSyzySSWPlIXpY=";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   installPhase = ''
     runHook preInstall
 
@@ -37,7 +30,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -m 644 ./truststore.jks $out/lib/e-imzo/
     cp -r ./lib $out/lib/e-imzo/
 
-    install -m 755 "${exec}" $out/bin/e-imzo
+    makeWrapper ${jre8}/bin/java $out/bin/e-imzo \
+      --set LD_LIBRARY_PATH "${
+        lib.makeLibraryPath [
+          udev
+          pcsclite
+        ]
+      }" \
+      --add-flags "-Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.${stdenvNoCC.hostPlatform.extensions.sharedLibrary}" \
+      --add-flags "-jar $out/lib/e-imzo/E-IMZO.jar"
 
     runHook postInstall
   '';
