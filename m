From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-network-displays: add glib-networking for TLS connections
Date: Mon, 23 Mar 2026 12:19:06 +0000
Message-ID: <502572.patch.a79fb6129032@nixpkgs.nixlore.dev>
In-Reply-To: <502572@nixpkgs.nixlore.dev>
References: <502572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502572/commits/a79fb6129032216d9c3877179d706cbc9262d103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #502092.
---
 pkgs/by-name/gn/gnome-network-displays/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-network-displays/package.nix b/pkgs/by-name/gn/gnome-network-displays/package.nix
index 9e3ec5c16c23..681954677367 100644
--- a/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ b/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -19,6 +19,7 @@
   glib,
   networkmanager,
   json-glib,
+  glib-networking,
   libadwaita,
   libportal-gtk4,
   libpulseaudio,
@@ -62,6 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     networkmanager
     json-glib
+    # Not stricly required according to configure phase log, but putting it
+    # here adds gio modules to the GIO_EXTRA_MODULES environment variables - as
+    # required for TLS. See https://github.com/NixOS/nixpkgs/issues/502092
+    glib-networking
     libadwaita
     libportal-gtk4
     libpulseaudio
