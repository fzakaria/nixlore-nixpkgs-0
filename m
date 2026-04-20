From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] shanggu-fonts: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:28 +0000
Message-ID: <511832.patch.438b24ee50e2@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/438b24ee50e2f3ac5e492ca9e23d09ae24e09f60
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shanggu-fonts/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shanggu-fonts/package.nix b/pkgs/by-name/sh/shanggu-fonts/package.nix
index e61a88569404..09d56c861f42 100644
--- a/pkgs/by-name/sh/shanggu-fonts/package.nix
+++ b/pkgs/by-name/sh/shanggu-fonts/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  p7zip,
+  _7zz,
 }:
 let
   version = "1.028";
@@ -32,14 +32,16 @@ stdenvNoCC.mkDerivation {
 
   outputs = [ "out" ] ++ extraOutputs;
 
-  nativeBuildInputs = [ p7zip ];
+  nativeBuildInputs = [
+    _7zz
+  ];
 
   unpackPhase = ''
     runHook preUnpack
   ''
   + lib.strings.concatLines (
     lib.attrsets.mapAttrsToList (name: value: ''
-      7z x ${value} -o${name}
+      7zz x ${value} -o${name}
     '') source
   )
   + ''
