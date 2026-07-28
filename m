From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepass: remove gtk2
Date: Tue, 28 Jul 2026 08:57:16 +0000
Message-ID: <546595.patch.e8239d6678a1@nixpkgs.nixlore.dev>
In-Reply-To: <546595@nixpkgs.nixlore.dev>
References: <546595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546595/commits/e8239d6678a139f18cc118f7ecbb1a2d1a3e7cba
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index 79a8cce1dc0b..d248a4a4977c 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -14,7 +14,6 @@
   coreutils,
   unixtools,
   glib,
-  gtk2,
   makeDesktopItem,
   plugins ? [ ],
 }:
@@ -61,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     unzip
     mono
@@ -120,8 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   # is found and does not pollute output path.
   binPaths = lib.concatStringsSep ":" (map (x: x + "/bin") plugins);
 
-  dynlibPath = lib.makeLibraryPath [ gtk2 ];
-
   installPhase = ''
     runHook preInstall
 
