From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdmap: add missing wrapGAppsHook3
Date: Fri, 23 Jan 2026 06:27:57 +0000
Message-ID: <482940.patch.d1117d1396e2@nixpkgs.nixlore.dev>
In-Reply-To: <482940@nixpkgs.nixlore.dev>
References: <482940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482940/commits/d1117d1396e2786b5ac91a8271a8ae3d5b3281c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes runtime crash when opening the file chooser:

  (gdmap:976370): GLib-GIO-ERROR **: 22:26:42.947: Settings schema 'org.gtk.Settings.FileChooser' is not installed
  Trace/breakpoint trap      (core dumped) ./result/bin/gdmap

(cherry picked from commit 46c993e9a9d835a4265f5f01f98a0d091db44781)
---
 pkgs/by-name/gd/gdmap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gdmap/package.nix b/pkgs/by-name/gd/gdmap/package.nix
index 37e26d4f4ada..b021bbf3bd02 100644
--- a/pkgs/by-name/gd/gdmap/package.nix
+++ b/pkgs/by-name/gd/gdmap/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   libxml2,
   gettext,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation {
@@ -26,6 +27,7 @@ stdenv.mkDerivation {
     meson
     ninja
     pkg-config
+    wrapGAppsHook3
   ];
   buildInputs = [
     gtk3
