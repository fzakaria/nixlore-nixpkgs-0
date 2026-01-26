From: "hideyosh1" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] winetricks: add unrar-free dependency
Date: Mon, 26 Jan 2026 21:33:21 +0000
Message-ID: <484159.patch.a2b61e7e03c1@nixpkgs.nixlore.dev>
In-Reply-To: <484159@nixpkgs.nixlore.dev>
References: <484159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484159/commits/a2b61e7e03c185be48823c2844b64b5116357f03
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

winetricks: add unrar-free dependency
---
 .../emulators/wine/winetricks.nix             | 58 ++++++++++++++-----
 1 file changed, 45 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 76e9ee4b621f..609aadfb0fc5 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -2,20 +2,23 @@
   lib,
   stdenv,
   callPackage,
-  perl,
-  which,
+  makeWrapper,
+  bash,
+  cabextract,
   coreutils,
-  zenity,
   curl,
-  cabextract,
-  unzip,
-  p7zip,
-  gnused,
-  gnugrep,
-  bash,
   gawk,
+  gnugrep,
+  gnused,
   gnutar,
+  unrar-free,
   gzip,
+  p7zip,
+  perl,
+  unzip,
+  which,
+  zenity,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,6 +30,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     perl
     which
+    makeWrapper
   ];
 
   # coreutils is for sha1sum
@@ -45,18 +49,46 @@ stdenv.mkDerivation rec {
     gawk
     gnutar
     gzip
+    unrar-free
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
   doCheck = false; # requires "bashate"
 
-  postInstall = ''
-    sed -i \
-      -e '2i PATH="${pathAdd}:$PATH"' \
-      "$out/bin/winetricks"
+  postPatch = ''
+    patchShebangs src/winetricks
+    substituteInPlace src/winetricks \
+      --replace-fail 'command -v unrar' 'command -v unrar-free' \
+      --replace-fail 'w_try unrar' 'w_try unrar-free'
   '';
 
+  postInstall =
+    let
+      runtimeDependencies = [
+        bash
+        cabextract
+        coreutils
+        curl
+        gawk
+        gnugrep
+        gnused
+        gnutar
+        gzip
+        p7zip
+        perl
+        unrar-free
+        unzip
+        which
+        zenity
+      ];
+    in
+    ''
+      wrapProgram $out/bin/winetricks \
+        --prefix PATH : "${lib.makeBinPath runtimeDependencies}" \
+        --set WINETRICKS_LATEST_VERSION_CHECK "disabled"
+    '';
+
   passthru = {
     inherit (src) updateScript;
   };
