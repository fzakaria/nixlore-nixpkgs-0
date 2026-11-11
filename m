From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gnome-keyring: build with systemd support
Date: Wed, 11 Nov 2026 13:00:27 +0000
Message-ID: <586703.patch.0b3be0d31fdd@nixpkgs.nixlore.dev>
In-Reply-To: <586703@nixpkgs.nixlore.dev>
References: <586703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586703/commits/0b3be0d31fdd07a4a50793ceb1d716930569aace
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install upstream's gnome-keyring-daemon.socket and .service user units.
Point the service at /run/wrappers/bin/gnome-keyring-daemon, as the
D-Bus and autostart files already are.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-keyring/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 0a794abac7b5..69c576e72531 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -15,11 +15,13 @@
   libcap_ng,
   libselinux,
   p11-kit,
+  systemdLibs,
   wrapGAppsNoGuiHook,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   gnome,
   useWrappedDaemon ? true,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     libselinux
     gcr_3
     p11-kit
+  ]
+  ++ lib.optionals withSystemd [
+    systemdLibs
   ];
 
   nativeCheckInputs = [ dbus ];
@@ -64,8 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     # installation directories
     "-Dpkcs11-config=${placeholder "out"}/etc/pkcs11" # todo: this should probably be /share/p11-kit/modules
     "-Dpkcs11-modules=${placeholder "out"}/lib/pkcs11"
-    # TODO: enable socket activation
-    "-Dsystemd=disabled"
+    (lib.mesonEnable "systemd" withSystemd)
   ];
 
   doCheck = true;
@@ -95,7 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     # Use wrapped gnome-keyring-daemon with cap_ipc_lock=ep
     + lib.optionalString useWrappedDaemon ''
-      files=($out/etc/xdg/autostart/* $out/share/dbus-1/services/*)
+      files=(
+        $out/etc/xdg/autostart/*
+        $out/share/dbus-1/services/*
+        ${lib.optionalString withSystemd "$out/share/systemd/user/gnome-keyring-daemon.service"}
+      )
 
       for file in "''${files[@]}"; do
         substituteInPlace "$file" \
