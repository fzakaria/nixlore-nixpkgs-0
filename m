From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kingstvis: use finalAttrs style
Date: Mon, 31 Aug 2026 03:12:46 +0000
Message-ID: <558228.patch.d58d4102773e@nixpkgs.nixlore.dev>
In-Reply-To: <558228@nixpkgs.nixlore.dev>
References: <558228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558228/commits/d58d4102773ef663fd3e837edf5d207516dfbfa2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingstvis/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 327e47d697f8..88b81073a628 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -18,17 +18,14 @@
   zlib,
 }:
 
-let
+buildFHSEnv (finalAttrs: {
   pname = "kingstvis";
   version = "3.6.1";
+
   src = fetchzip {
-    url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
+    url = "http://res.kingst.site/kfs/KingstVIS_v${finalAttrs.version}.tar.gz";
     hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
   };
-in
-
-buildFHSEnv {
-  inherit pname version;
 
   targetPkgs = pkgs: [
     dbus
@@ -48,11 +45,11 @@ buildFHSEnv {
   ];
 
   extraInstallCommands = ''
-    install -Dvm644 ${src}/Driver/99-Kingst.rules \
+    install -Dvm644 ${finalAttrs.src}/Driver/99-Kingst.rules \
       $out/lib/udev/rules.d/99-Kingst.rules
   '';
 
-  runScript = "${src}/KingstVIS";
+  runScript = "${finalAttrs.src}/KingstVIS";
 
   meta = {
     description = "Kingst Virtual Instruments Studio, software for logic analyzers";
@@ -62,4 +59,4 @@ buildFHSEnv {
     maintainers = [ lib.maintainers.luisdaranda ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
