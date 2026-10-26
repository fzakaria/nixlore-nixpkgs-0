From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome-keyring: drop cap_ipc_lock wrapper
Date: Mon, 26 Oct 2026 10:00:24 +0000
Message-ID: <579163.patch.2675b28d6d29@nixpkgs.nixlore.dev>
In-Reply-To: <579163@nixpkgs.nixlore.dev>
References: <579163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579163/commits/2675b28d6d294d8bf1d5c714081d78ad29d7d44f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam_gnome_keyring execs the compiled-in store path, so the daemon
started at login never actually had the capability. Only the
XDG autostart and D-Bus entries went through the wrapper, and only
when PAM had not started the daemon first.

The capability is also not actually needed, gnome-keyring works
fine without it and uses mlock() for secure memory.
---
 nixos/modules/services/desktops/gnome/gnome-keyring.nix | 7 -------
 pkgs/by-name/bi/bitwarden-desktop/package.nix           | 2 +-
 pkgs/by-name/gn/gnome-keyring/package.nix               | 2 +-
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index 1987c3d328b1..40b64341e5d2 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -36,12 +36,5 @@ in
     xdg.portal.extraPortals = [ pkgs.gnome-keyring ];
 
     security.pam.services.login.enableGnomeKeyring = true;
-
-    security.wrappers.gnome-keyring-daemon = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_ipc_lock=ep";
-      source = "${pkgs.gnome-keyring}/bin/gnome-keyring-daemon";
-    };
   };
 }
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index db41eff15180..b3169060b295 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -148,7 +148,7 @@ buildNpmPackage (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    (gnome-keyring.override { useWrappedDaemon = false; })
+    gnome-keyring
   ];
 
   checkFlags = [
diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 8e2a949adfc8..b51cdeeb2959 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -20,7 +20,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   gnome,
-  useWrappedDaemon ? true,
+  useWrappedDaemon ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
