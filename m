From: "james7132" <contact@no-bull.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: Add environmentFiles option
Date: Tue, 17 Mar 2026 09:15:07 +0000
Message-ID: <500670.patch.6f3bc3c96421@nixpkgs.nixlore.dev>
In-Reply-To: <500670@nixpkgs.nixlore.dev>
References: <500670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500670/commits/6f3bc3c964212ff5bc2bf9d4002c1bca89b22802
X-GitHub-Login: james7132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 0d6c7eb055d4..e81b6520e7b2 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -440,6 +440,18 @@ in
       type = types.path;
     };
 
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/keys/grafana.env" ];
+      description = ''
+        List of paths to files to load as systemd environment files.
+        This is useful to avoid putting secrets into the nix store.
+        See <https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#override-configuration-with-environment-variables/>
+        for more information.
+      '';
+    };
+
     openFirewall = mkOption {
       type = types.bool;
       default = false;
@@ -2097,6 +2109,7 @@ in
         WorkingDirectory = cfg.dataDir;
         User = "grafana";
         Restart = "on-failure";
+        EnvironmentFile = cfg.environmentFiles;
         RuntimeDirectory = "grafana";
         RuntimeDirectoryMode = "0755";
         # Hardening
