From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/sshguard: improve code locality for onfigfile content
Date: Sat, 18 Oct 2025 17:39:49 +0000
Message-ID: <453278.patch.fda4c7075ccf@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/fda4c7075ccf3231aa1ae1d10969ed623074fbc2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 39 +++++++++-----------
 1 file changed, 18 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index d0bd467be1e4..303913d40073 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -6,25 +6,6 @@
 }:
 let
   cfg = config.services.sshguard;
-
-  configFile =
-    let
-      args = lib.concatStringsSep " " (
-        [
-          "-afb"
-          "-p info"
-          "-o cat"
-          "-n1"
-        ]
-        ++ (map (name: "-t ${lib.escapeShellArg name}") cfg.services)
-      );
-      backend = if config.networking.nftables.enable then "sshg-fw-nft-sets" else "sshg-fw-ipset";
-    in
-    pkgs.writeText "sshguard.conf" ''
-      BACKEND="${pkgs.sshguard}/libexec/${backend}"
-      LOGREADER="LANG=C ${config.systemd.package}/bin/journalctl ${args}"
-    '';
-
 in
 {
 
@@ -112,7 +93,23 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    environment.etc."sshguard.conf".source = configFile;
+    environment.etc."sshguard.conf".text =
+      let
+        args = lib.concatStringsSep " " (
+          [
+            "-afb"
+            "-p info"
+            "-o cat"
+            "-n1"
+          ]
+          ++ (map (name: "-t ${lib.escapeShellArg name}") cfg.services)
+        );
+        backend = if config.networking.nftables.enable then "sshg-fw-nft-sets" else "sshg-fw-ipset";
+      in
+      ''
+        BACKEND="${pkgs.sshguard}/libexec/${backend}"
+        LOGREADER="LANG=C ${config.systemd.package}/bin/journalctl ${args}"
+      '';
 
     systemd.services.sshguard = {
       description = "SSHGuard brute-force attacks protection system";
@@ -121,7 +118,7 @@ in
       after = [ "network.target" ];
       partOf = lib.optional config.networking.firewall.enable "firewall.service";
 
-      restartTriggers = [ configFile ];
+      restartTriggers = [ config.environment.etc."sshguard.conf".source ];
 
       path =
         with pkgs;
