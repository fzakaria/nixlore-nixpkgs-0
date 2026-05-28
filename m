From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apktool: 2.2.1 -> 3.0.2
Date: Thu, 28 May 2026 16:05:07 +0000
Message-ID: <525249.patch.e4c958a6390a@nixpkgs.nixlore.dev>
In-Reply-To: <525249@nixpkgs.nixlore.dev>
References: <525249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525249/commits/e4c958a6390ad28a78320854f1fc9618d8538f79
X-GitHub-Login: qrzbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apktool/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
index 3132e200e007..a9426671e3b7 100644
--- a/pkgs/by-name/ap/apktool/package.nix
+++ b/pkgs/by-name/ap/apktool/package.nix
@@ -19,14 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apktool";
-  version = "2.12.1";
+  version = "3.0.2";
 
   src = fetchurl {
     urls = [
-      "https://bitbucket.org/iBotPeaches/apktool/downloads/apktool_${finalAttrs.version}.jar"
       "https://github.com/iBotPeaches/Apktool/releases/download/v${finalAttrs.version}/apktool_${finalAttrs.version}.jar"
     ];
-    hash = "sha256-Zs9FJKSkWn9WVn0Issm27CN7zdeM7mn9SlnIoCQ66vo=";
+    hash = "sha256-7uRmmnBKFOBiNAfmcBsLkYh+YeHkBJy3qCgz4Urotf0=";
   };
 
   dontUnpack = true;
@@ -38,19 +37,26 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     install -D ${finalAttrs.src} "$out/libexec/apktool/apktool.jar"
     mkdir -p "$out/bin"
+
+    # Keep the default JVM flags from Apktool's upstream launcher script:
+    # https://github.com/iBotPeaches/Apktool/blob/b4a8719101b250b6ad26a7829482c06767a7bbc4/scripts/linux/apktool#L57-L61
     makeWrapper "${jre}/bin/java" "$out/bin/apktool" \
-        --add-flags "-jar $out/libexec/apktool/apktool.jar" \
-        --prefix PATH : ${lib.getBin aapt}
+      --add-flags "-Xmx1024M" \
+      --add-flags "-Dfile.encoding=utf-8" \
+      --add-flags "-Djdk.util.zip.disableZip64ExtraFieldValidation=true" \
+      --add-flags "-Djdk.nio.zipfs.allowDotZipEntry=true" \
+      --add-flags "-jar $out/libexec/apktool/apktool.jar" \
+      --prefix PATH : ${lib.getBin aapt}
   '';
 
   meta = {
     description = "Tool for reverse engineering Android apk files";
     mainProgram = "apktool";
-    homepage = "https://ibotpeaches.github.io/Apktool/";
+    homepage = "https://apktool.org";
     changelog = "https://github.com/iBotPeaches/Apktool/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ qrzbing ];
     platforms = with lib.platforms; unix;
   };
 })
