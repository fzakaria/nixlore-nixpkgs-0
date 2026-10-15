From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uim: add gtk4 support
Date: Thu, 15 Oct 2026 12:02:45 +0000
Message-ID: <574426.patch.3775cc7a0741@nixpkgs.nixlore.dev>
In-Reply-To: <574426@nixpkgs.nixlore.dev>
References: <574426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574426/commits/3775cc7a074154c8a42311e0d2c5f0c46cd4e867
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uim/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ui/uim/package.nix b/pkgs/by-name/ui/uim/package.nix
index d6aa92ba7f4c..7c026f885d0e 100644
--- a/pkgs/by-name/ui/uim/package.nix
+++ b/pkgs/by-name/ui/uim/package.nix
@@ -20,6 +20,8 @@
   withGtk ? true,
   withGtk3 ? withGtk,
   gtk3,
+  withGtk4 ? withGtk,
+  gtk4,
   # Was never enabled in the history of this package and is not needed by any
   # dependent package, hence disabled to save up closure size.
   withQt ? false,
@@ -75,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withAnthy anthy
   ++ lib.optional withGtk3 gtk3
+  ++ lib.optional withGtk4 gtk4
   ++ lib.optionals withQt5 [
     qt5.qtbase
     qt5.qtx11extras
@@ -110,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withAnthy "--with-anthy-utf8"
   ++ lib.optional withGtk3 "--with-gtk3"
+  ++ lib.optional withGtk4 "--with-gtk4"
   ++ lib.optionals withQt5 [
     "--with-qt5"
     "--with-qt5-immodule"
