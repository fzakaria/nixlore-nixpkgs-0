From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-calculator: add glib-networking
Date: Mon, 31 Aug 2026 15:00:59 +0000
Message-ID: <558433.patch.050b1791bce5@nixpkgs.nixlore.dev>
In-Reply-To: <558433@nixpkgs.nixlore.dev>
References: <558433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558433/commits/050b1791bce53f101c8730895d40761fa855fd07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes loading exchange rates on systems that don't already include
the glib-networking GIO module search path in `GIO_EXTRA_MODULES`.

See https://github.com/NixOS/nixpkgs/issues/558094 for details.

(cherry picked from commit ff0b37d5cd848f50e2dacc795552916eb8f8087c)
---
 pkgs/by-name/gn/gnome-calculator/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
index 523d23f66fc2..e896adf76eed 100644
--- a/pkgs/by-name/gn/gnome-calculator/package.nix
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -14,6 +14,7 @@
   libxml2,
   gtk4,
   glib,
+  glib-networking,
   gtksourceview5,
   wrapGAppsHook4,
   gnome,
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     glib
+    glib-networking
     libxml2
     gtksourceview5
     mpfr
