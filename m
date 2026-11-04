From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: use systemdLibs instead of systemd
Date: Wed, 04 Nov 2026 16:23:36 +0000
Message-ID: <583222.patch.eabd36bdadcf@nixpkgs.nixlore.dev>
In-Reply-To: <583222@nixpkgs.nixlore.dev>
References: <583222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583222/commits/eabd36bdadcf2e25d9298b5d72953b568773be79
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use systemdLibs instead of systemd
- Drop ExecReload since it is not present in the upstream unit
---
 pkgs/by-name/db/dbus-broker/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index dd59f9faa64e..16df8701bf18 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
   dbus,
   linuxHeaders,
-  systemd,
+  systemdLibs,
   expat,
 }:
 
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     c-utf8
     dbus
     linuxHeaders
-    systemd
+    systemdLibs
     expat
   ];
 
@@ -175,9 +175,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install -Dm444 $src/README.md $out/share/doc/dbus-broker/README
-
-    sed -i $out/lib/systemd/{system,user}/dbus-broker.service \
-      -e 's,^ExecReload.*busctl,ExecReload=${systemd}/bin/busctl,'
   '';
 
   doCheck = true;
