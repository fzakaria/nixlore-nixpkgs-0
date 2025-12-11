From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dyalog: 19.0.50027 -> 20.0.52753
Date: Thu, 11 Dec 2025 18:07:41 +0000
Message-ID: <469934.patch.7a0e2864a827@nixpkgs.nixlore.dev>
In-Reply-To: <469934@nixpkgs.nixlore.dev>
References: <469934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469934/commits/7a0e2864a827bce28a110ac441f3170cdecc8008
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.dyalog.com/documentation_200.htm#RNT
https://docs.dyalog.com/20.0/release-notes/announcements
---
 pkgs/by-name/dy/dyalog/dyalogscript.patch | 2 +-
 pkgs/by-name/dy/dyalog/package.nix        | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dy/dyalog/dyalogscript.patch b/pkgs/by-name/dy/dyalog/dyalogscript.patch
index 3b15aa514112..092d69027af9 100644
--- a/pkgs/by-name/dy/dyalog/dyalogscript.patch
+++ b/pkgs/by-name/dy/dyalog/dyalogscript.patch
@@ -6,7 +6,7 @@ index c99912738ec2..adeda1fe964e 100755
  #set -x
  ## DO NOT CHANGE THIS FILE
  
--INSTALLDIR="/opt/mdyalog/19.0/64/unicode"
+-INSTALLDIR="/opt/mdyalog/20.0/64/unicode"
 +INSTALLDIR="@installdir@"
  EXE="dyalog"
  
diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 8a9f5502db2e..67bd1a571ee6 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dyalog";
-  version = "19.0.50027";
+  version = "20.0.52753";
   shortVersion = lib.versions.majorMinor finalAttrs.version;
 
   src =
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp aplkeys.sh default.dse dyalog dyalogc dyalog.rt dyalog.dcfg.template dyalog.ver.dcfg.template languagebar.json mapl StartupSession.aplf ${dyalogHome}
 
     mkdir ${dyalogHome}/lib
-    cp lib/{conga35_64.so,dyalog64.so,libconga35ssl64.so} ${dyalogHome}/lib
+    cp lib/{conga36_64.so,dyalog64.so,libconga36ssl64.so} ${dyalogHome}/lib
 
     # Only keep the most useful workspaces
     mkdir ${dyalogHome}/ws
@@ -111,11 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString htmlRendererSupport ''
     cp -r locales ${dyalogHome}
     cp libcef.so libEGL.so libGLESv2.so libvk_swiftshader.so libvulkan.so.1 ${dyalogHome}
-    cp chrome-sandbox icudtl.dat snapshot_blob.bin v8_context_snapshot.bin vk_swiftshader_icd.json *.pak ${dyalogHome}
+    cp chrome-sandbox icudtl.dat v8_context_snapshot.bin vk_swiftshader_icd.json *.pak ${dyalogHome}
     cp lib/htmlrenderer.so ${dyalogHome}/lib
   ''
   + lib.optionalString sqaplSupport ''
-    cp lib/cxdya65u64u.so ${dyalogHome}/lib
+    cp lib/cxdya66u64u.so ${dyalogHome}/lib
     cp ws/sqapl.dws ${dyalogHome}/ws
     cp odbc.ini.sample sqapl.err sqapl.ini ${dyalogHome}
   ''
