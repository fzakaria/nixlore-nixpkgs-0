From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nmh: refactor
Date: Thu, 24 Jul 2025 01:12:21 +0000
Message-ID: <427926.patch.44b853f7ecba@nixpkgs.nixlore.dev>
In-Reply-To: <427926@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926/commits/44b853f7ecba76797037e3ad08c3bc6d58d6c9a0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmh/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index 42c92b00db0e..4b92436f02d7 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   autoreconfHook,
   bison,
-  coreutils,
   cyrus_sasl,
   db,
   fetchurl,
@@ -28,16 +27,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./reproducible-build-date.patch ];
 
-  postPatch = ''
-    substituteInPlace \
-      sbr/arglist.c \
-      uip/mhbuildsbr.c \
-      uip/whatnowsbr.c \
-      uip/slocal.c \
-      --replace-fail '"/bin/sh"' '"${runtimeShell}"'
+  postPatch =
+    # patch hardcoded shell
+    ''
+      substituteInPlace \
+        sbr/arglist.c \
+        uip/mhbuildsbr.c \
+        uip/whatnowsbr.c \
+        uip/slocal.c \
+        --replace-fail '"/bin/sh"' '"${runtimeShell}"'
+    ''
     # the "cleanup" pseudo-test makes diagnosing test failures a pain
-    ln -s -f ${stdenv}/bin/true test/cleanup
-  '';
+    + ''
+      ln -sf ${stdenv}/bin/true test/cleanup
+    '';
 
   nativeBuildInputs = [
     autoreconfHook
@@ -55,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
-  NIX_CFLAGS_COMPILE = "-Wno-stringop-truncation";
   doCheck = true;
   enableParallelBuilding = true;
 
