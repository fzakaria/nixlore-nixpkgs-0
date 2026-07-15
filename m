From: "Alex Spaulding" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.2.957 -> 4.2.985
Date: Wed, 15 Jul 2026 19:42:36 +0000
Message-ID: <542338.patch.9f1699c44679@nixpkgs.nixlore.dev>
In-Reply-To: <542338@nixpkgs.nixlore.dev>
References: <542338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542338/commits/9f1699c4467932c9d0e064d3f707b4386ccae629
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore AppImage type-2 magic for 4.2.985+ extracts. Add
aspauldingcode as maintainer.
---
 pkgs/by-name/be/beeper/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 23af3cace5f0..a2e262f622fb 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  runCommand,
   fetchurl,
   appimageTools,
   makeWrapper,
@@ -10,13 +11,21 @@
 }:
 let
   pname = "beeper";
-  version = "4.2.957";
+  version = "4.2.985";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-    hash = "sha256-wUGUwWopQ8ox2+UP5hXIIF2XVLQmZyhfb712S8JjTGk=";
+    hash = "sha256-oWJdpZL+Q8/jaI/WJfgXUisPASuvHkxU6rOeJkedHSM=";
   };
+  # Beeper 4.2.985+ ships AppImages without the type-2 magic bytes
+  # (ASCII "AI" + 0x02 at ELF offset 8) that appimageTools.extract requires.
+  linuxSrc = runCommand "Beeper-${version}-appimage" { inherit src; } ''
+    cp $src $out
+    chmod +w $out
+    printf 'AI\x02' | dd of=$out bs=1 seek=8 conv=notrunc status=none
+  '';
   appimageContents = appimageTools.extract {
-    inherit pname version src;
+    inherit pname version;
+    src = linuxSrc;
 
     postExtract = ''
       appRoot="$out/resources/app"
@@ -35,7 +44,6 @@ let
 
       # hide version status element on about page otherwise an error message is shown
       sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $appRoot/build-browser/*.css
-
     '';
   };
 in
@@ -89,6 +97,7 @@ appimageTools.wrapAppImage {
     maintainers = with lib.maintainers; [
       jshcmpbll
       zh4ngx
+      aspauldingcode
     ];
     platforms = [ "x86_64-linux" ];
   };
