From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: 2.8.4 -> 2.8.5
Date: Sat, 02 May 2026 03:19:58 +0000
Message-ID: <515722.patch.858d9ab7533e@nixpkgs.nixlore.dev>
In-Reply-To: <515722@nixpkgs.nixlore.dev>
References: <515722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515722/commits/858d9ab7533e96797da7e2ed1d1a9deabd052b4e
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <adam@saronic.com>
---
 pkgs/by-name/nu/nut/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
index 305950b908ea..d6155dd10e79 100644
--- a/pkgs/by-name/nu/nut/package.nix
+++ b/pkgs/by-name/nu/nut/package.nix
@@ -7,6 +7,7 @@
   fetchurl,
   freeipmi,
   gd,
+  glib,
   i2c-tools,
   libgpiod_1,
   libmodbus,
@@ -49,11 +50,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nut";
-  version = "2.8.4";
+  version = "2.8.5";
 
   src = fetchurl {
     url = "https://networkupstools.org/source/${lib.versions.majorMinor finalAttrs.version}/nut-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-ATC6gup58Euk80xSSahZQ5d+/ZhO199q7BpRjVo1lPg=";
+    sha256 = "GL8y5Z63ZLE9o8T6cDhJJtf6WEyzHS/n8TelcGM+7sE=";
   };
 
   patches = [
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     avahi
     freeipmi
     gd
+    glib
     libtool
     libusb1
     modbus
@@ -108,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdsystempresetdir=$(out)/lib/systemd/system-preset"
     "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
     "--with-systemdshutdowndir=$(out)/lib/systemd/system-shutdown"
+    "--with-systemdsysusersdir=$(out)/lib/sysusers.d"
     "--with-systemdtmpfilesdir=$(out)/lib/tmpfiles.d"
     "--with-udev-dir=$(out)/etc/udev"
     "--with-user=nutmon"
