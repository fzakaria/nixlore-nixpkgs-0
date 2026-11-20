From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] whisparr_3: clean up
Date: Fri, 20 Nov 2026 23:43:18 +0000
Message-ID: <591073.patch.cfc83789aeb7@nixpkgs.nixlore.dev>
In-Reply-To: <591073@nixpkgs.nixlore.dev>
References: <591073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591073/commits/cfc83789aeb740969879db04a27b61e915b0448e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index eb88280eea87..e8dea81cca7d 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -21,6 +21,7 @@ let
   ffprobe = lib.getExe' openur-ffmpeg "ffprobe";
   libsqlite3 = "${lib.getLib sqlite}/lib/libsqlite3${sharedLibrary}";
   libvips = "${lib.getLib vips}/lib/${vipsLibrary}";
+  nodejs-slim = nodejs-slim_24;
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
   vipsLibrary =
     if stdenvNoCC.hostPlatform.isDarwin then
@@ -66,8 +67,8 @@ buildDotnetModule (finalAttrs: {
   installPath = "${placeholder "out"}/lib/whisparr/bin";
 
   postInstall = ''
-    cp -a ${finalAttrs.passthru.frontend} $dotnetInstallPath/UI
-    cp ${finalAttrs.passthru.package_info} $dotnetInstallPath/../package_info
+    cp -a ${finalAttrs.passthru.frontend} "$dotnetInstallPath"/UI
+    cp ${finalAttrs.passthru.package_info} "$dotnetInstallPath"/../package_info
     ln -s ${ffprobe} "$dotnetInstallPath"/ffprobe
     ln -s ${libsqlite3} "$dotnetInstallPath"/libe_sqlite3${sharedLibrary}
     ln -s ${libvips} "$dotnetInstallPath"/${vipsLibrary}
@@ -141,7 +142,7 @@ buildDotnetModule (finalAttrs: {
       strictDeps = true;
 
       nativeBuildInputs = [
-        nodejs-slim_24
+        nodejs-slim
         yarnBuildHook
         yarnConfigHook
       ];
@@ -153,7 +154,7 @@ buildDotnetModule (finalAttrs: {
 
       installPhase = ''
         runHook preInstall
-        mv _output/UI $out
+        mv _output/UI "$out"
         runHook postInstall
       '';
     };
@@ -185,11 +186,11 @@ buildDotnetModule (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "Whisparr";
     maintainers = with lib.maintainers; [ connor-grady ];
+    platforms = lib.platforms.unix;
     sourceProvenance = with lib.sourceTypes; [
       binaryBytecode
       binaryNativeCode
       fromSource
     ];
-    platforms = lib.platforms.unix;
   };
 })
