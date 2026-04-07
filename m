From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-rpi: 6.12.62-1+rpt1 -> 6.12.75-1+rpt1
Date: Tue, 07 Apr 2026 17:52:44 +0000
Message-ID: <507671.patch.db3b2013d573@nixpkgs.nixlore.dev>
In-Reply-To: <507671@nixpkgs.nixlore.dev>
References: <507671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507671/commits/db3b2013d5737a74bb4af2287a7931a558f727ca
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor kernel upgrade, with changes both from upstream and from RPi.

Changes: https://github.com/raspberrypi/linux/commits/89050b1059997d38d55462b323b099a6436dc10d
---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index c7bd79345811..f66abe0c8582 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -9,8 +9,8 @@
 
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
-  modDirVersion = "6.12.62";
-  hash = "sha256-jcSzPoCCnmZU1GDBUWAljIUjZRzbfdh2aQB9/GOc5mQ=";
+  modDirVersion = "6.12.75";
+  hash = "sha256-qrljd20n4tj/7C7gzNnxw7JIyEF2Ppf1PWm2a7vxh1w=";
 in
 lib.overrideDerivation
   (buildLinux (
@@ -23,8 +23,8 @@ lib.overrideDerivation
       src = fetchFromGitHub {
         owner = "raspberrypi";
         repo = "linux";
-        # https://github.com/RPi-Distro/linux-packaging/raw/refs/tags/pios/1%256.12.62-1+rpt1/debian/changelog
-        rev = "a1073743767f9e7fdc7017ababd2a07ea0c97c1c";
+        # https://github.com/RPi-Distro/linux-packaging/raw/refs/tags/pios/1%256.12.75-1+rpt1/debian/changelog
+        rev = "89050b1059997d38d55462b323b099a6436dc10d";
         inherit hash;
       };
 
