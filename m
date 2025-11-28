From: "Y.D.X." <73375426+YDX-2147483647@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_edusong:_4.0_=E2=86=92_4.2?=
Date: Fri, 28 Nov 2025 04:36:53 +0000
Message-ID: <465824.patch.46d3ed7e0ab1@nixpkgs.nixlore.dev>
In-Reply-To: <465824@nixpkgs.nixlore.dev>
References: <465824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465824/commits/46d3ed7e0ab15b3d2318b11e9436af30d640a6ec
X-GitHub-Login: YDX-2147483647
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates-to: #400759
---
 pkgs/by-name/ed/edusong/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edusong/package.nix b/pkgs/by-name/ed/edusong/package.nix
index 96a436d44061..103a02454009 100644
--- a/pkgs/by-name/ed/edusong/package.nix
+++ b/pkgs/by-name/ed/edusong/package.nix
@@ -6,7 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "edusong";
-  version = "4.0";
+  version = "4.2";
+  # Do not trust the version 4.0/4.00 specified in edusun.pdf on the homepage, which describes the Big5 version of the font.
+  # This Unicode version has its dedicated version in the OpenType name table.
+  # Nevertheless, there are three records in the name table (in different languages) and they are inconsistent.
+  # “Version 4.2, December, 2024” is the latest record, and is consistent with the filename.
 
   src = fetchzip {
     name = "edusong-${finalAttrs.version}";
@@ -18,11 +22,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/share/fonts/
     mv eduSong_Unicode*.ttf $out/share/fonts/eduSong_Unicode\(2024年12月\).ttf
   '';
+  # The original filename in the zip has (2024年12月) encoded in Big5, resulting in garbage characters.
 
   meta = {
     description = "MOE Song font, a Song-style Chinese character typeface";
     longDescription = ''
-      A Song-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). The Song style is also referred to as 宋體, 宋体, sòngtǐ, 明體, 明体, or míngtǐ, in Chinese; 명조체, 明朝體, or myeongjo in Korean; 明朝体, みんちょうたい, or minchōtai in Japanese.
+      A Song-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Its family name is MOESongUN (UN stands for Unicode). The Song style is also referred to as 宋體, 宋体, sòngtǐ, 明體, 明体, or míngtǐ, in Chinese; 명조체, 明朝體, or myeongjo in Korean; 明朝体, みんちょうたい, or minchōtai in Japanese.
     '';
     homepage = "https://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=48";
     license = lib.licenses.cc-by-nd-30;
