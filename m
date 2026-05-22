From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] ballerburg: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:09 +0000
Message-ID: <522846.patch.eb9d9f4c3a99@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/eb9d9f4c3a99cb5c8c7adf77c1f4973f75da441e
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/ballerburg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/ballerburg/package.nix b/pkgs/by-name/ba/ballerburg/package.nix
index 1c3a003b68aa..c8234ea16611 100644
--- a/pkgs/by-name/ba/ballerburg/package.nix
+++ b/pkgs/by-name/ba/ballerburg/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Generate and install icon files
     for size in 16 32 48 64 72 96 128 192 512 1024; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert ${icon} -sample "$size"x"$size" \
+      magick ${icon} -sample "$size"x"$size" \
         -background white -gravity south -extent "$size"x"$size" \
         $out/share/icons/hicolor/"$size"x"$size"/apps/ballerburg.png
     done
