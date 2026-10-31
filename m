From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitnuro: 1.5.0 -> 2.0.0
Date: Sat, 31 Oct 2026 04:07:51 +0000
Message-ID: <581258.patch.1e711a7ce9c3@nixpkgs.nixlore.dev>
In-Reply-To: <581258@nixpkgs.nixlore.dev>
References: <581258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581258/commits/1e711a7ce9c370fb79a2552ef75ea830ef222aa4
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitnuro/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitnuro/package.nix b/pkgs/by-name/gi/gitnuro/package.nix
index 1a777e586905..7f925f61169a 100644
--- a/pkgs/by-name/gi/gitnuro/package.nix
+++ b/pkgs/by-name/gi/gitnuro/package.nix
@@ -5,24 +5,24 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
-  jre,
+  jdk25,
   libGL,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitnuro";
-  version = "1.5.0";
+  version = "2.0.0";
 
   src = fetchurl (
     if stdenv.hostPlatform.system == "x86_64-linux" then
       {
-        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-x86_64-${finalAttrs.version}.jar";
-        hash = "sha256-EoBjw98O5gO2wTO34KMiFeteryYapZC83MUfIqxtbmQ=";
+        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/${finalAttrs.version}/Gitnuro-linux-x86_64-2.0-${finalAttrs.version}.jar";
+        hash = "sha256-7AaIHJT++xW9YSDoNUmx4YsOS7uqxTAQs4QJtLfubvg=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       {
-        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${finalAttrs.version}/Gitnuro-linux-arm_aarch64-${finalAttrs.version}.jar";
-        hash = "sha256-oAmCapu9xFS1LMasj21q39Q/4yjLh6MZx79tC8Yjlec=";
+        url = "https://github.com/JetpackDuba/Gitnuro/releases/download/${finalAttrs.version}/Gitnuro-linux-arm_aarch64-2.0-${finalAttrs.version}.jar";
+        hash = "sha256-BBTkXcHGBHRRDFyrVP8yH+5vhBQCU9kkv0jb3i19zSE=";
       }
     else
       throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    makeWrapper ${jre}/bin/java $out/bin/gitnuro \
+    makeWrapper ${jdk25}/bin/java $out/bin/gitnuro \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
       --add-flags "-jar $src"
 
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "FOSS Git multiplatform client based on Compose and JGit";
     homepage = "https://gitnuro.com/";
+    downloadPage = "https://github.com/JetpackDuba/Gitnuro";
     license = lib.licenses.gpl3Plus;
     platforms = [
       "x86_64-linux"
