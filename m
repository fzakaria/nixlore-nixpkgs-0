From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/facter: skip hostPlatform when nixpkgs.pkgs is set
Date: Tue, 09 Jun 2026 16:49:39 +0000
Message-ID: <530006.patch.bf94fe9af3f5@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/bf94fe9af3f56e4aae0efe68399080e56a6f62d8
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index b61806b6106f..f99ca9aba2e2 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   lib,
   ...
 }:
@@ -7,8 +8,12 @@
   config =
     let
       detectedSystem = config.hardware.facter.report.system or null;
+      canSetHostPlatform =
+        detectedSystem != null
+        && !config.boot.isContainer
+        && !options.nixpkgs.pkgs.isDefined;
     in
-    lib.mkIf (!config.boot.isContainer && detectedSystem != null) {
+    lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
     };
 }
