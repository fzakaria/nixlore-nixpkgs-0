From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/facter: skip hostPlatform when the option is read-only v6
Date: Tue, 09 Jun 2026 16:49:44 +0000
Message-ID: <530006.patch.ac730c21b555@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/ac730c21b555eef891632f95be2346c0bea0934e
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index f4f38251b4ab..b6d4370b2e5b 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   lib,
   ...
 }:
@@ -7,7 +8,8 @@
   config =
     let
       detectedSystem = config.hardware.facter.report.system or null;
-      canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !(config.nixpkgs ? pkgs);
+      hasExternalPkgs = options.nixpkgs.pkgs.isDefined || (config.nixpkgs ? pkgs);
+      canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !hasExternalPkgs;
     in
     lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
