From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qqmusic: 1.1.7 -> 1.1.8
Date: Tue, 25 Nov 2025 08:56:25 +0000
Message-ID: <464850.patch.e1146432ce24@nixpkgs.nixlore.dev>
In-Reply-To: <464850@nixpkgs.nixlore.dev>
References: <464850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464850/commits/e1146432ce249b6dcd9306c69b8680e3827a764a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14bdba52f9ac4089a97bd39a654aaefd9b36cf16)
---
 pkgs/by-name/qq/qqmusic/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 4e35c80b4a9a..c242c0532c72 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -21,6 +21,7 @@
   libdbusmenu,
   libglvnd,
   libpulseaudio,
+  mesa,
   nspr,
   nss,
   pango,
@@ -34,10 +35,11 @@
 ################################################################################
 stdenv.mkDerivation (finalAttrs: {
   pname = "qqmusic";
-  version = "1.1.7";
+  version = "1.1.8";
   src = fetchurl {
-    url = "https://dldir1.qq.com/music/clntupate/linux/qqmusic_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-NPJHH7VwTzdNY87jFh28GaPjT7kRMweGI/XTOBAzM5E=";
+    url = "https://c.y.qq.com/cgi-bin/file_redirect.fcg?bid=dldir&file=ecosfile_plink%2Fmusic_clntupate%2Flinux%2Fother%2Fqqmusic_${finalAttrs.version}_amd64.deb&sign=1-d1ca4d5c5a8369b26af88e881ba3ac544066a899dcaea29778b35c9f648e6fee-68cb7c1c";
+    name = "qqmusic.deb";
+    hash = "sha256-QtGNaow8F0FOW228DDrIk7slQMHFwJzpDSQYQ8xZN4g=";
   };
 
   nativeBuildInputs = [
@@ -61,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdbusmenu
     libglvnd
     libpulseaudio
+    mesa
     nspr
     nss
     pango
@@ -119,9 +122,9 @@ stdenv.mkDerivation (finalAttrs: {
       categories = [ "AudioVideo" ];
       extraConfig = {
         "Name[zh_CN]" = "QQ音乐";
-        "Name[zh_TW]" = "QQ音乐";
+        "Name[zh_TW]" = "QQ音樂";
         "Comment[zh_CN]" = "腾讯QQ音乐";
-        "Comment[zh_TW]" = "腾讯QQ音乐";
+        "Comment[zh_TW]" = "騰訊QQ音樂";
       };
     })
   ];
@@ -133,5 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "qqmusic";
   };
 })
