From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/facter: roolback skip hostPlatform when the option is read-only
Date: Tue, 09 Jun 2026 16:49:45 +0000
Message-ID: <530006.patch.332891d130f6@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/332891d130f6a05d4306439f015e6310d0f373fe
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index b6d4370b2e5b..2e6097211a6a 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,3 +1,20 @@
+# {
+#   config,
+#   options,
+#   lib,
+#   ...
+# }:
+# {
+#   config =
+#     let
+#       detectedSystem = config.hardware.facter.report.system or null;
+#       hasExternalPkgs = options.nixpkgs.pkgs.isDefined || (config.nixpkgs ? pkgs);
+#       canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !hasExternalPkgs;
+#     in
+#     lib.mkIf canSetHostPlatform {
+#       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
+#     };
+# }
 {
   config,
   options,
@@ -5,13 +22,12 @@
   ...
 }:
 {
-  config =
+  config.nixpkgs =
     let
       detectedSystem = config.hardware.facter.report.system or null;
-      hasExternalPkgs = options.nixpkgs.pkgs.isDefined || (config.nixpkgs ? pkgs);
-      canSetHostPlatform = detectedSystem != null && !config.boot.isContainer && !hasExternalPkgs;
+      canSetHostPlatform = detectedSystem != null && !(options.nixpkgs.hostPlatform.readOnly or false);
     in
     lib.mkIf canSetHostPlatform {
-      nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
+      hostPlatform = lib.mkDefault detectedSystem;
     };
 }
