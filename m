From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulky: 3.9 -> 4.0
Date: Thu, 20 Nov 2025 00:53:46 +0000
Message-ID: <463340.patch.0aab329d05ba@nixpkgs.nixlore.dev>
In-Reply-To: <463340@nixpkgs.nixlore.dev>
References: <463340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463340/commits/0aab329d05ba95098153453da49e964d341e3a08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/bulky/compare/3.9...4.0
---
 pkgs/by-name/bu/bulky/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
index f926e9979b78..2592d397beb1 100644
--- a/pkgs/by-name/bu/bulky/package.nix
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -10,17 +10,18 @@
   gtk3,
   glib,
   common-licenses,
+  xapp-symbolic-icons,
 }:
 
 stdenv.mkDerivation rec {
   pname = "bulky";
-  version = "3.9";
+  version = "4.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "bulky";
     tag = version;
-    hash = "sha256-LrArLx0AOEaeAvLBVhV9ho5H+qeiaBfjs8+iV5W9u+w=";
+    hash = "sha256-BHMCtvnz3Ua4pa3Pnh2PbxZ9a0vJOJ+Se2/DaPbUqQA=";
   };
 
   nativeBuildInputs = [
@@ -45,10 +46,10 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace usr/lib/bulky/bulky.py \
-                     --replace "/usr/share/locale" "$out/share/locale" \
-                     --replace /usr/share/bulky "$out/share/bulky" \
-                     --replace /usr/share/common-licenses "${common-licenses}/share/common-licenses" \
-                     --replace __DEB_VERSION__  "${version}"
+      --replace-fail "/usr/share/locale" "$out/share/locale" \
+      --replace-fail /usr/share/bulky "$out/share/bulky" \
+      --replace-fail /usr/share/common-licenses "${common-licenses}/share/common-licenses" \
+      --replace-fail __DEB_VERSION__  "${version}"
   '';
 
   installPhase = ''
@@ -63,6 +64,12 @@ stdenv.mkDerivation rec {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : ${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}
+    )
+  '';
+
   meta = with lib; {
     description = "Bulk rename app";
     mainProgram = "bulky";
