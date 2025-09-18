From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-drivers: fix paths in udev rules
Date: Thu, 18 Sep 2025 18:44:28 +0000
Message-ID: <444087.patch.62aeb4379185@nixpkgs.nixlore.dev>
In-Reply-To: <444087@nixpkgs.nixlore.dev>
References: <444087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444087/commits/62aeb4379185b5185854b5892e907d18cc85166e
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index a9f579fb6154..2023553cd3db 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -8,6 +8,7 @@
   pahole,
   gitUpdater,
   udevCheckHook,
+  bash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     echo "Running postInstallhook"
+    substituteInPlace usr/lib/udev/rules.d/* \
+      --replace-quiet "/bin/bash" "${lib.getExe bash}" \
+      --replace-quiet "/bin/sh" "${lib.getExe bash}"
     install -Dm 0644 -t $out/etc/udev/rules.d usr/lib/udev/rules.d/*
   '';
 
