From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unix-privesc-check: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:59:43 +0000
Message-ID: <515203.patch.dd7e4a8e9562@nixpkgs.nixlore.dev>
In-Reply-To: <515203@nixpkgs.nixlore.dev>
References: <515203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515203/commits/dd7e4a8e9562e40a626326d137ffc920800a7f76
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. fake/execer
directives have no runtime equivalent and are dropped — the script's
own conditional logic handles missing tools (lanscan is HP-UX-only,
mount/passwd guarded). Now uses finalAttrs since resholve's lack of
support for it (abathur/resholve#107) no longer applies.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 .../by-name/un/unix-privesc-check/package.nix | 76 ++++++++-----------
 1 file changed, 33 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
index 11270f3465e5..5842a3dcb713 100644
--- a/pkgs/by-name/un/unix-privesc-check/package.nix
+++ b/pkgs/by-name/un/unix-privesc-check/package.nix
@@ -1,13 +1,15 @@
 {
   lib,
-  resholve,
   fetchurl,
-  gawk,
+  makeWrapper,
+  stdenvNoCC,
+
   bash,
   binutils,
   coreutils,
   file,
   findutils,
+  gawk,
   glibc,
   gnugrep,
   gnused,
@@ -19,14 +21,12 @@
   which,
 }:
 
-# resholve does not yet support `finalAttrs` call pattern hence `rec`
-# https://github.com/abathur/resholve/issues/107
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unix-privesc-check";
   version = "1.4";
 
   src = fetchurl {
-    url = "https://pentestmonkey.net/tools/unix-privesc-check/unix-privesc-check-${version}.tar.gz";
+    url = "https://pentestmonkey.net/tools/unix-privesc-check/unix-privesc-check-${finalAttrs.version}.tar.gz";
     hash = "sha256-4fhef2n6ut0jdWo9dqDj2GSyHih2O2DOLmGBKQ0cGWk=";
   };
 
@@ -34,49 +34,39 @@ resholve.mkDerivation rec {
     ./unix-privesc-check.patch # https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1944428796
   ];
 
-  solutions = {
-    unix-privesc-check = {
-      scripts = [ "bin/unix-privesc-check" ];
-      interpreter = "${bash}/bin/bash";
-      inputs = [
-        gawk
-        bash
-        binutils # for strings command
-        coreutils
-        file
-        findutils # for xargs command
-        glibc # for ldd command
-        gnugrep
-        gnused
-        net-tools
-        openssh
-        postgresql # for psql command
-        ps
-        util-linux # for swapon command
-        which
-      ];
-      fake = {
-        external = [
-          "lanscan" # lanscan exists only for HP-UX OS
-          "mount" # Getting same error described in https://github.com/abathur/resholve/issues/29
-          "passwd" # Getting same error described in https://github.com/abathur/resholve/issues/29
-        ];
-      };
-      execer = [
-        "cannot:${glibc.bin}/bin/ldd"
-        "cannot:${postgresql}/bin/psql"
-        "cannot:${openssh}/bin/ssh-add"
-        "cannot:${util-linux.bin}/bin/swapon"
-      ];
-    };
-  };
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     runHook preInstall
+
     install -Dm 755 unix-privesc-check $out/bin/unix-privesc-check
+
     runHook postInstall
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/unix-privesc-check \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          binutils # for strings command
+          coreutils
+          file
+          findutils # for xargs command
+          gawk
+          glibc # for ldd command
+          gnugrep
+          gnused
+          net-tools
+          openssh
+          postgresql # for psql command
+          ps
+          util-linux # for swapon command
+          which
+        ]
+      }
+  '';
+
   meta = {
     description = "Find misconfigurations that could allow local unprivilged users to escalate privileges to other users or to access local apps";
     mainProgram = "unix-privesc-check";
@@ -85,4 +75,4 @@ resholve.mkDerivation rec {
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Plus;
   };
-}
+})
