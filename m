From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimagereader: fix build
Date: Sun, 25 Oct 2026 21:23:10 +0000
Message-ID: <578985.patch.67bf71f0ee06@nixpkgs.nixlore.dev>
In-Reply-To: <578985@nixpkgs.nixlore.dev>
References: <578985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578985/commits/67bf71f0ee068cf0cc72aa0839a0151f5b7b9faa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimagereader/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index 8e4b916adfd6..ec3e460a515b 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -9,7 +9,7 @@
   podofo,
   libjpeg,
   djvulibre,
-  libxmlxx3,
+  libxmlxx5,
   libzip,
   tesseract,
   intltool,
@@ -19,6 +19,7 @@
   python3,
   doxygen,
   enchant,
+  writableTmpDirAsHomeHook,
 
   # Gtk deps
   # upstream gImagereader supports Qt too
@@ -58,11 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     enchant
     gobject-introspection
     wrapGAppsHook3
+    writableTmpDirAsHomeHook
   ]
   ++ lib.optionals withQt6 [ qt6Packages.wrapQtAppsHook ];
 
   buildInputs = [
-    libxmlxx3
+    libxmlxx5
     libzip
     libuuid
     sane-backends
