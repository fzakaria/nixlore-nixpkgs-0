From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: 4.19.4 -> 4.20.0
Date: Mon, 14 Sep 2026 11:42:34 +0000
Message-ID: <563181.patch.78377c2cd990@nixpkgs.nixlore.dev>
In-Reply-To: <563181@nixpkgs.nixlore.dev>
References: <563181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563181/commits/78377c2cd9907de50240660ceffef0a5d1ffd5ae
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planify/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 3ececb7f0c93..0920d9c47646 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -11,6 +11,7 @@
   evolution-data-server-gtk4,
   glib,
   glib-networking,
+  gnome-online-accounts,
   gst_all_1,
   gtk4,
   gtksourceview5,
@@ -29,15 +30,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planify";
-  version = "4.19.4";
+  version = "4.20.0";
 
   src = fetchFromGitHub {
     owner = "alainm23";
     repo = "planify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TUtaz0dYy4j6WBcHCLJR5+Rh6PwcU51PfxvdgEUM+vU=";
+    hash = "sha256-0d5EzbPs2MIdnIjLGBY6JRmXJ/NFjO4DPom0WY989mQ=";
+    fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # Don't check updates
+    sed -i -e '/check_for_updates.begin/d' src/Layouts/Sidebar.vala
+  '';
+
   nativeBuildInputs = [
     desktop-file-utils
     meson
@@ -51,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     evolution-data-server-gtk4
     glib
     glib-networking
+    gnome-online-accounts
     # Needed for GtkMediaStream creation with success.ogg, see #311295.
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
