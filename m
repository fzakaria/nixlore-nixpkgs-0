From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polari: Switch to girepository-2.0
Date: Sat, 08 Nov 2025 15:45:46 +0000
Message-ID: <459789.patch.2505ca46231c@nixpkgs.nixlore.dev>
In-Reply-To: <459789@nixpkgs.nixlore.dev>
References: <459789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459789/commits/2505ca46231c79e18e6a5ec96ded819040d74718
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to launch with gjs-1.85: cannot register existing type 'GIRepository'
---
 pkgs/by-name/po/polari/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/po/polari/package.nix b/pkgs/by-name/po/polari/package.nix
index 7703671c9319..70ee17118cf9 100644
--- a/pkgs/by-name/po/polari/package.nix
+++ b/pkgs/by-name/po/polari/package.nix
@@ -3,6 +3,7 @@
   lib,
   itstool,
   fetchurl,
+  fetchpatch,
   gdk-pixbuf,
   telepathy-glib,
   gjs,
@@ -42,6 +43,13 @@ stdenv.mkDerivation rec {
     # If we wrap it in a shell script, gjs can no longer run it.
     # Let’s change the code to run the script directly by making it executable and having gjs in shebang.
     ./make-thumbnailer-wrappable.patch
+
+    # Switch to girepository-2.0
+    # https://gitlab.gnome.org/GNOME/polari/-/merge_requests/356
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/polari/-/commit/d7946c7fe39f112cd3f751bb95b170446022980d.patch";
+      hash = "sha256-naRzZ5Iple11HJ+d8DL9oJy3C4VKLkz+FdMuhO7sc7k=";
+    })
   ];
 
   propagatedUserEnvPkgs = [ telepathy-idle ];
