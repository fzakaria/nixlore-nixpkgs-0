From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/facter: Fix linting and CI
Date: Tue, 09 Jun 2026 16:49:38 +0000
Message-ID: <530006.patch.2c758730c895@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/2c758730c8955de92f651f6eea7b4b8fc451c9a8
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json          | 3 +++
 nixos/modules/hardware/facter/facter.md  | 6 +++++-
 nixos/modules/hardware/facter/system.nix | 8 +++-----
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 88cb8f37f146..566a49b3d357 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -11,6 +11,9 @@
   "module-hardware-facter-debugging-nvd": [
     "index.html#module-hardware-facter-debugging-nvd"
   ],
+  "module-hardware-facter-debugging-changes": [
+      "index.html#module-hardware-facter-debugging-changes"
+  ],
   "module-hardware-facter-features": [
     "index.html#module-hardware-facter-features"
   ],
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index 5682dfcdd3c6..0b7093c726ad 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -117,7 +117,11 @@ Examples:
 ```nix
 {
   hardware.facter.changes = {
-    "boot.initrd.availableKernelModules".disk = [ "ahci" "nvme" "sd_mod" ];
+    "boot.initrd.availableKernelModules".disk = [
+      "ahci"
+      "nvme"
+      "sd_mod"
+    ];
   };
 }
 ```
diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index 668ebf4e8a36..b61806b6106f 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,16 +1,14 @@
 {
   config,
-  options,
   lib,
   ...
 }:
 {
-  config.nixpkgs =
+  config =
     let
       detectedSystem = config.hardware.facter.report.system or null;
-      canSetHostPlatform = detectedSystem != null && !(options.nixpkgs.hostPlatform.readOnly or false);
     in
-    lib.mkIf canSetHostPlatform {
-      hostPlatform = lib.mkDefault detectedSystem;
+    lib.mkIf (!config.boot.isContainer && detectedSystem != null) {
+      nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
     };
 }
