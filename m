From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arm-trusted-firmware: add armTrustedFirmwareRK3576
Date: Sat, 21 Nov 2026 22:20:40 +0000
Message-ID: <591503.patch.d603efb8dcf2@nixpkgs.nixlore.dev>
In-Reply-To: <591503@nixpkgs.nixlore.dev>
References: <591503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591503/commits/d603efb8dcf2d31e33c89727b0c9befd01d99962
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This platform is available since v2.15.0.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 7 +++++++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 8 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 3fbd98e1903e..72033834115c 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -210,6 +210,13 @@ in
     filesToInstall = [ "build/${platform}/release/bl31/bl31.elf" ];
   };
 
+  armTrustedFirmwareRK3576 = buildArmTrustedFirmware rec {
+    extraMakeFlags = [ "bl31" ];
+    platform = "rk3576";
+    extraMeta.platforms = [ "aarch64-linux" ];
+    filesToInstall = [ "build/${platform}/release/bl31/bl31.elf" ];
+  };
+
   armTrustedFirmwareRK3588 = buildArmTrustedFirmware rec {
     extraMakeFlags = [ "bl31" ];
     platform = "rk3588";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 901036b7eb87..38f5d9665d58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7052,6 +7052,7 @@ with pkgs;
     armTrustedFirmwareRK3328
     armTrustedFirmwareRK3399
     armTrustedFirmwareRK3568
+    armTrustedFirmwareRK3576
     armTrustedFirmwareRK3588
     armTrustedFirmwareS905
     ;
