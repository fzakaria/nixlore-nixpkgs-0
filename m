From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 11:25:17 +0000
Message-ID: <491357.patch.e98ad7228e5b@nixpkgs.nixlore.dev>
In-Reply-To: <491357@nixpkgs.nixlore.dev>
References: <491357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491357/commits/e98ad7228e5b128e9c072b45df4cefb0e16dd51e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torcs/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index e35e35932e0b..9ab747770b84 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -1,4 +1,5 @@
 {
+  imagemagick,
   stdenv,
   symlinkJoin,
   torcs-without-data,
@@ -20,7 +21,11 @@ let
 
     installTargets = "export datainstall";
     postInstall = ''
-      install -D -m644 Ticon.png $out/share/pixmaps/torcs.png
+      mkdir -p $out/share/icons/hicolor/64x64/apps
+      ${imagemagick}/bin/magick Ticon.png -resize 64x64 $out/share/icons/hicolor/64x64/apps/torcs.png
+
+      substituteInPlace torcs.desktop \
+        --replace-fail "Icon=torcs.png" "Icon=torcs"
       install -D -m644 torcs.desktop $out/share/applications/torcs.desktop
     '';
 
