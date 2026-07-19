From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stamp: add missing glib-networking dependency
Date: Sun, 19 Jul 2026 09:25:25 +0000
Message-ID: <543460.patch.de27704fc5c7@nixpkgs.nixlore.dev>
In-Reply-To: <543460@nixpkgs.nixlore.dev>
References: <543460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543460/commits/de27704fc5c79f864b7a7f0674e7ad5c63221664
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise it fails to load mail folders, and instead logs
> Error getting folder: TLS support is not available

it's common for desktop environments, terminals, etc to leak
their own gio dependencies (like glib-networking) into child
environments; launch with `env -u GIO_EXTRA_MODULES stamp` for
a more reliable repro.
---
 pkgs/by-name/st/stamp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
index 553e879c4285..ca8aa92575b1 100644
--- a/pkgs/by-name/st/stamp/package.nix
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -11,6 +11,7 @@
   webkitgtk_6_0,
   blueprint-compiler,
   evolution-data-server-gtk4,
+  glib-networking,
   gst_all_1,
   libportal-gtk4,
   libpsl,
@@ -44,6 +45,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     evolution-data-server-gtk4
+    glib-networking
     gst_all_1.gstreamer
     libadwaita
     libportal-gtk4
