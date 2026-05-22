From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] goattracker: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:19 +0000
Message-ID: <522846.patch.8e246c0023e0@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/8e246c0023e07b940da6f521f9f8595b0b40e1bf
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goattracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goattracker/package.nix b/pkgs/by-name/go/goattracker/package.nix
index 492f1e8fafd5..86ff64fe1d49 100644
--- a/pkgs/by-name/go/goattracker/package.nix
+++ b/pkgs/by-name/go/goattracker/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    convert goattrk2.bmp goattracker.png
+    magick goattrk2.bmp goattracker.png
     install -Dm644 goattracker.png $out/share/icons/hicolor/32x32/apps/goattracker.png
     ${lib.optionalString (
       !isStereo
