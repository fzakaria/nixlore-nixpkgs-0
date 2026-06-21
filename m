From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nocturne: add a gdk-pixbuf module
Date: Sun, 21 Jun 2026 23:15:35 +0000
Message-ID: <534072.patch.ea043f1ce4a2@nixpkgs.nixlore.dev>
In-Reply-To: <534072@nixpkgs.nixlore.dev>
References: <534072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534072/commits/ea043f1ce4a2c6d0f179684c9543a206420a4406
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94bf14f66474dbb50ea4534e7a7a363f5495ed77)
---
 pkgs/by-name/no/nocturne/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index b4e28a603185..5bb0c476b0e1 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -21,6 +21,11 @@
   libsecret,
   gst_all_1,
   xdg-user-dirs,
+  gnome,
+  librsvg,
+  webp-pixbuf-loader,
+  libavif,
+  libheif,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -78,6 +83,19 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pillow
   ];
 
+  preInstall = ''
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          librsvg
+          webp-pixbuf-loader
+          libavif
+          libheif.lib
+        ];
+      }
+    }"
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
