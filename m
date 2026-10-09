From: "Justin Ward" <jward92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-control-center: depend on gdm for the org.gnome.login-screen schema
Date: Fri, 09 Oct 2026 18:15:12 +0000
Message-ID: <572210.patch.5316ce09354c@nixpkgs.nixlore.dev>
In-Reply-To: <572210@nixpkgs.nixlore.dev>
References: <572210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572210/commits/5316ce09354c0160d90fa3f8923febdc108edc85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Users panel only shows the "Fingerprint Login" row when it can load
GDM's org.gnome.login-screen schema (panels/system/users/cc-user-page.c,
update_fingerprint_row_state); without it the row is hidden before
fprintd is consulted at all. The schema ships in the gdm package under
share/gsettings-schemas/, which the gnome-control-center wrapper did not
carry. GNOME Shell's own wrapper has it, but that does not help:
org.gnome.Settings is DBusActivatable, so the Shell starts it through
D-Bus activation and it runs as a dbus-:1.x-org.gnome.Settings@N.service
under the user manager, with the manager's environment rather than the
Shell's. So the row never appeared on NixOS even with
services.fprintd.enable and a supported reader.

Add gdm to buildInputs so the wrapper picks up its schema directory, as
is already done for the gtk3 and mutter schemas.

Fixes #561267

Assisted-by: Claude Code (Claude Fable 5.1)
(cherry picked from commit d837f639cba42d06bad0d4688ec7fc10d6624642)
---
 pkgs/by-name/gn/gnome-control-center/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 19c2c61da20a..11ae7b5b82f7 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -13,6 +13,7 @@
   docbook-xsl-nons,
   fontconfig,
   gdk-pixbuf,
+  gdm,
   gettext,
   glib,
   glib-networking,
@@ -114,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     cups
     fontconfig
     gdk-pixbuf
+    gdm # org.gnome.login-screen schema, gates the fingerprint row in the Users panel
     glib
     glib-networking
     gcr_4
