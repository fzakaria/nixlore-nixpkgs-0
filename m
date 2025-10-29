From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-gtk: drop support for gtk2
Date: Wed, 29 Oct 2025 16:33:39 +0000
Message-ID: <456772.patch.b3b5e4e314d2@nixpkgs.nixlore.dev>
In-Reply-To: <456772@nixpkgs.nixlore.dev>
References: <456772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456772/commits/b3b5e4e314d25aea817e3831a22ce1627c156ea0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
index b27ecea3c3fd..089d83283df7 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
@@ -7,7 +7,6 @@
   fcitx5,
   gobject-introspection,
   glib,
-  gtk2,
   gtk3,
   gtk4,
   fmt,
@@ -45,8 +44,8 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DGOBJECT_INTROSPECTION_GIRDIR=share/gir-1.0"
     "-DGOBJECT_INTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
-  ]
-  ++ lib.optional (!withGTK2) "-DENABLE_GTK2_IM_MODULE=off";
+    "-DENABLE_GTK2_IM_MODULE=off"
+  ];
 
   buildInputs = [
     glib
@@ -66,8 +65,7 @@ stdenv.mkDerivation rec {
     dbus
     at-spi2-core
     libXtst
-  ]
-  ++ lib.optional withGTK2 gtk2;
+  ];
 
   nativeBuildInputs = [
     cmake
