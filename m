From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/facter: skip hostPlatform when the option is read-only v5
Date: Tue, 09 Jun 2026 16:49:43 +0000
Message-ID: <530006.patch.ea8c99d305fe@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/ea8c99d305fef8d6e4876a16bb109d7650496f5f
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index c993da6a4eed..f4f38251b4ab 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,7 +1,5 @@
-# nixos/modules/hardware/facter/system.nix
 {
   config,
-  options,
   lib,
   ...
 }:
@@ -9,11 +7,7 @@
   config =
     let
       detectedSystem = config.hardware.facter.report.system or null;
-      canSetHostPlatform =
-        detectedSystem != null
-        && !config.boot.isContainer
-        && !options.nixpkgs.pkgs.isDefined
-        && !options.nixpkgs.hostPlatform.isDefined;
+      canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !(config.nixpkgs ? pkgs);
     in
     lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
