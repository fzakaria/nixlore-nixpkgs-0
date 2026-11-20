From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scroll-reverser: 1.9 -> 2.1.1
Date: Fri, 20 Nov 2026 18:20:34 +0000
Message-ID: <590946.patch.a02ec226d07e@nixpkgs.nixlore.dev>
In-Reply-To: <590946@nixpkgs.nixlore.dev>
References: <590946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590946/commits/a02ec226d07ed7f9585e7c82e82e7798a3d84e3b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-reverser/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
index 3b4fdffeaa7b..0a9863c15695 100644
--- a/pkgs/by-name/sc/scroll-reverser/package.nix
+++ b/pkgs/by-name/sc/scroll-reverser/package.nix
@@ -7,14 +7,14 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "scroll-reverser";
-  version = "1.9";
+  version = "2.1.1";
 
   src = fetchurl {
     url = "https://pilotmoon.com/downloads/ScrollReverser-${finalAttrs.version}.zip";
-    hash = "sha256-CWHbtvjvTl7dQyvw3W583UIZ2LrIs7qj9XavmkK79YU=";
+    hash = "sha256-ZUoruzaPOc98qa3LTYPBLFcvLGSIbvUBKUmv2Bz2lpE=";
   };
 
-  dontUnpack = true;
+  sourceRoot = ".";
 
   nativeBuildInputs = [ unzip ];
 
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$out/Applications"
-    unzip -d "$out/Applications" $src
+    cp -R *.app "$out/Applications"
 
     runHook postInstall
   '';
