From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fa_1: use installFonts
Date: Mon, 22 Jun 2026 21:44:53 +0000
Message-ID: <534395.patch.9a908cdda411@nixpkgs.nixlore.dev>
In-Reply-To: <534395@nixpkgs.nixlore.dev>
References: <534395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534395/commits/9a908cdda411dc289a5dd265a5c3eac3321f671b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fa_1/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fa/fa_1/package.nix b/pkgs/by-name/fa/fa_1/package.nix
index 433225f080c0..77c9649a05b8 100644
--- a/pkgs/by-name/fa/fa_1/package.nix
+++ b/pkgs/by-name/fa/fa_1/package.nix
@@ -2,29 +2,20 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-let
-  majorVersion = "0";
-  minorVersion = "100";
-in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fa_1";
-  version = "${majorVersion}.${minorVersion}";
+  version = "0.100";
 
   src = fetchzip {
-    url = "https://dotcolon.net/files/fonts/fa_1_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/fa_1_${lib.replaceString "." "" finalAttrs.version}.zip";
     hash = "sha256-BPJ+wZMYXY/yg5oEgBc5YnswA6A7w6V0gdv+cac0qdc=";
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://dotcolon.net/font/fa_1/";
@@ -33,4 +24,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ minijackson ];
     license = lib.licenses.ofl;
   };
-}
+})
