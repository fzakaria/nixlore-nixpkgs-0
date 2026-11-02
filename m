From: =?utf-8?q?C=C3=A9dric_LE_ROY?= <cedric@le-roy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.dash-to-dock: make Dbusmenu typelib available
Date: Mon, 02 Nov 2026 16:21:58 +0000
Message-ID: <582299.patch.f192c192b643@nixpkgs.nixlore.dev>
In-Reply-To: <582299@nixpkgs.nixlore.dev>
References: <582299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582299/commits/f192c192b643a3b2007c79e2fb999f126a1817de
X-GitHub-Login: CedricLE-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbusmenuUtils.js imports gi://Dbusmenu at module load time, but the
libdbusmenu typelib is not in GNOME Shell's GI search path on NixOS.
The import fails silently and the extension logs, three times per
session:

  Failed to import DBusMenu, quicklists are not available: Error:
  Requiring Dbusmenu, version none: Typelib file for namespace
  'Dbusmenu' (any version) not found

As a result, dock icon quicklists are reduced.

Prepend libdbusmenu's girepository-1.0 directory to the search path at
the top of dbusmenuUtils.js, the same way it is already done for
copyous@boerdereinar.dev.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 7f9d5f46553c..8f9ca23bb6be 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -13,6 +13,7 @@
   gobject-introspection,
   gsound,
   hddtemp,
+  libdbusmenu,
   libgda6,
   libgtop,
   libhandy,
@@ -90,6 +91,12 @@ lib.trivial.pipe super [
     '';
   }))
 
+  (patchExtension "dash-to-dock@micxgx.gmail.com" (old: {
+    preInstall = ''
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libdbusmenu}/lib/girepository-1.0');\n" dbusmenuUtils.js
+    '';
+  }))
+
   (patchExtension "ddterm@amezin.github.com" (old: {
     nativeBuildInputs = [
       gobject-introspection
