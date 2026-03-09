From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-desktop-with-plugins: use structuredAttrs instead of passAsFile
Date: Mon, 09 Mar 2026 15:25:58 +0000
Message-ID: <498265.patch.d7d1ad9e90d8@nixpkgs.nixlore.dev>
In-Reply-To: <498265@nixpkgs.nixlore.dev>
References: <498265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498265/commits/d7d1ad9e90d8a6c68ab5ec7ef32670749aa7b221
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
index 48ccec922720..3c0b3d6eb7ec 100644
--- a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -17,8 +17,6 @@ stdenv.mkDerivation {
 
   paths = [ budgie-desktop ] ++ plugins;
 
-  passAsFile = [ "paths" ];
-
   nativeBuildInputs = [
     glib
     gobject-introspection.setupHook
@@ -36,7 +34,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out
-    for i in $(cat $pathsPath); do
+    for i in "''${paths[@]}"; do
       ${lndir}/bin/lndir -silent $i $out
     done
   '';
@@ -50,6 +48,8 @@ stdenv.mkDerivation {
     )
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     inherit (budgie-desktop.meta)
       description
