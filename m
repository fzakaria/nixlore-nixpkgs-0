From: "WilliButz" <willibutz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-broker: re-add expat to inputs to fix build
Date: Wed, 28 Jan 2026 16:58:33 +0000
Message-ID: <484787.patch.01c38a15682e@nixpkgs.nixlore.dev>
In-Reply-To: <484787@nixpkgs.nixlore.dev>
References: <484787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484787/commits/01c38a15682e1e8af190e482d32ce6a22e69ca12
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to f82cda2388c1a47a72d4ea44ff04086d7b241d2d expat appeared as a
propagated build input from dbus.
---
 pkgs/by-name/db/dbus-broker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 88e40e8d455c..82528f959cf9 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -10,6 +10,7 @@
   dbus,
   linuxHeaders,
   systemd,
+  expat,
 }:
 
 let
@@ -146,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     linuxHeaders
     systemd
+    expat
   ];
 
   mesonFlags = [
