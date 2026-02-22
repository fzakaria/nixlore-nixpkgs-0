From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_rpi: 6.12.47-stable_20250916 -> 6.12.62-1+rpt1
Date: Sun, 22 Feb 2026 20:08:25 +0000
Message-ID: <493115.patch.79317a1ddf1e@nixpkgs.nixlore.dev>
In-Reply-To: <493115@nixpkgs.nixlore.dev>
References: <493115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493115/commits/79317a1ddf1ec463c32f5a1581648c68a6932fe3
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... Raspberry Pi folks stop tagging raspberrypi/linux GitHub repo
again. And this time they don't tag raspberrypi/firmware either. So, I
switched my reference point to Raspberry Pi OS, which publishes their
packaging for Linux kernel in RPi-Distro/linux-packaging.

The version is set to Debian packaging's version, and the commit comes
from the changelog entry for that version.
---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 7f93000e8ef4..c7bd79345811 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -9,22 +9,23 @@
 
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
-  modDirVersion = "6.12.47";
-  tag = "stable_20250916";
-  hash = "sha256-HG8Oc04V2t54l0SOn4gKmNJWQUrZfjWusgKcWvx74H0==";
+  modDirVersion = "6.12.62";
+  hash = "sha256-jcSzPoCCnmZU1GDBUWAljIUjZRzbfdh2aQB9/GOc5mQ=";
 in
 lib.overrideDerivation
   (buildLinux (
     args
     // {
-      version = "${modDirVersion}-${tag}";
+      version = "${modDirVersion}-1+rpt1";
       inherit modDirVersion;
       pname = "linux-rpi";
 
       src = fetchFromGitHub {
         owner = "raspberrypi";
         repo = "linux";
-        inherit tag hash;
+        # https://github.com/RPi-Distro/linux-packaging/raw/refs/tags/pios/1%256.12.62-1+rpt1/debian/changelog
+        rev = "a1073743767f9e7fdc7017ababd2a07ea0c97c1c";
+        inherit hash;
       };
 
       defconfig =
