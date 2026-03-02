From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] czkawka: fix build on darwin
Date: Mon, 02 Mar 2026 13:38:07 +0000
Message-ID: <495834.patch.3bf0bed9b90d@nixpkgs.nixlore.dev>
In-Reply-To: <495834@nixpkgs.nixlore.dev>
References: <495834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495834/commits/3bf0bed9b90de114459e7a838f7493c03368c4a7
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/cz/czkawka/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 578d2a70e774..6c1c2c83092a 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -49,9 +49,11 @@ let
       gdk-pixbuf
       glib
       gtk4
+      pango
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
       libglvnd
       libxkbcommon
-      pango
       wayland
     ];
 
@@ -78,7 +80,8 @@ let
 
     postFixup = ''
       wrapGApp $out/bin/czkawka_gui
-
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
       patchelf --add-rpath "${
         lib.makeLibraryPath [
           fontconfig
