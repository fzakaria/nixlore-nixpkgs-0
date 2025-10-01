From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linux: Build-in i2c-powermac on ppc64 systems
Date: Wed, 01 Oct 2025 14:51:03 +0000
Message-ID: <447752.patch.34b0a86bb23f@nixpkgs.nixlore.dev>
In-Reply-To: <447752@nixpkgs.nixlore.dev>
References: <447752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447752/commits/34b0a86bb23ff15fce8aea172b47293bd65e02e4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=713943
---
 pkgs/os-specific/linux/kernel/common-config.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 1626f9f29d09..0a1400a18a30 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1560,6 +1560,15 @@ let
         # avoid driver/FS trouble arising from unusual page size
         PPC_64K_PAGES = no;
         PPC_4K_PAGES = yes;
+
+        # Does not get auto-loaded on relevant systems, makes fans stuck at max speed.
+        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=713943 (2014 :<)
+        # > This module ought to be auto-loaded where it's needed, but somehow that
+        # > has broken.  I asked Benjamin Herrenschmidt (upstream powerpc maintainer
+        # > and the last person to touch it) and he was aware of this but hadn't got
+        # > round to working out why.  The workaround is to build it in[…].
+        # > (It won't do any harm on non-Mac systems.)
+        I2C_POWERMAC = yes;
       };
 
     accel = {
