From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: add buildLogRetention option
Date: Wed, 11 Nov 2026 06:59:00 +0000
Message-ID: <586585.patch.6cd067af3a38@nixpkgs.nixlore.dev>
In-Reply-To: <586585@nixpkgs.nixlore.dev>
References: <586585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586585/commits/6cd067af3a38561f5f94d3ea774aa269483cbf19
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix keeps a log for every build in /nix/var/log/nix/drvs and never
deletes them, so busy builders accumulate gigabytes of logs over time.

Let users expire them through systemd-tmpfiles. Only the modification
time is considered (mM), so reading a log via 'nix log' does not keep
it alive. The default stays null, which preserves the current behaviour.
---
 nixos/modules/services/system/nix-daemon.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 331690388555..639fb45f3c49 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -250,6 +250,18 @@ in
         '';
       };
 
+      buildLogRetention = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "30d";
+        description = ''
+          How long to keep the build logs in {file}`/nix/var/log/nix/drvs`,
+          as a systemd time span. `systemd-tmpfiles-clean` deletes older logs
+          daily, judged by modification time only, so reading a log does not
+          keep it. `null` keeps them forever.
+        '';
+      };
+
       # Environment variables for running Nix.
       envVars = lib.mkOption {
         type = lib.types.attrs;
@@ -277,6 +289,10 @@ in
     # The upstream Nix tmpfiles.d file assumes the daemon runs as root
     systemd.tmpfiles.packages = lib.mkIf (cfg.daemonUser == "root") [ nixPackage ];
 
+    systemd.tmpfiles.settings.nix-build-logs = lib.mkIf (cfg.buildLogRetention != null) {
+      "/nix/var/log/nix/drvs".e.age = "mM:${cfg.buildLogRetention}";
+    };
+
     systemd.sockets.nix-daemon.wantedBy = [ "sockets.target" ];
 
     systemd.services.nix-daemon = {
