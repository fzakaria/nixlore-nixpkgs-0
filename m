From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] barlow: use mkFont
Date: Sat, 24 Jan 2026 23:09:27 +0000
Message-ID: <483493.patch.d263ce5aad93@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/d263ce5aad9362cbe5b180dd2b00dab8012ac88a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barlow/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
index dc0b0439c40f..b342600a9424 100644
--- a/pkgs/by-name/ba/barlow/package.nix
+++ b/pkgs/by-name/ba/barlow/package.nix
@@ -1,31 +1,21 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+mkFont (finalAttrs: {
   pname = "barlow";
   version = "1.422";
 
   src = fetchFromGitHub {
     owner = "jpt";
     repo = "barlow";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-FG68o6qN/296RhSNDHFXYXbkhlXSZJgGhVjzlJqsksY=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
-    install -Dm644 fonts/ttf/*.ttf fonts/gx/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 fonts/eot/*.eot -t $out/share/fonts/eot
-    install -Dm644 fonts/woff/*.woff -t $out/share/fonts/woff
-    install -Dm644 fonts/woff2/*.woff2 -t $out/share/fonts/woff2
-
-    runHook postInstall
-  '';
+  installWebfonts = true;
 
   meta = {
     description = "Grotesk variable font superfamily";
@@ -34,4 +24,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
