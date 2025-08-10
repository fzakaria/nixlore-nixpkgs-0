From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: Add option to disable upstream debug logging
Date: Sun, 10 Aug 2025 02:28:20 +0000
Message-ID: <432412.patch.0bb6676d7443@nixpkgs.nixlore.dev>
In-Reply-To: <432412@nixpkgs.nixlore.dev>
References: <432412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432412/commits/0bb6676d7443cb1e77dfe17516dac505978be25a
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale by default sends logs upstream to a centralized logging
service. We can disable this by adding an env var
https://tailscale.com/kb/1011/log-mesh-traffic?tab=linux#opting-out-of-client-logging
---
 nixos/modules/services/networking/tailscale.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 80d0de468ee5..aaf30b5dc81f 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -44,6 +44,12 @@ in
       description = "Whether to disable the Taildrop feature for sending files between nodes.";
     };
 
+    disableUpstreamLogging = mkOption {
+      default = false;
+      type = types.bool;
+      description = "Whether to disable Tailscaled from sending debug logging upstream.";
+    };
+
     package = lib.mkPackageOption pkgs "tailscale" { };
 
     openFirewall = mkOption {
@@ -154,6 +160,9 @@ in
       ])
       ++ (lib.optionals (cfg.disableTaildrop) [
         "TS_DISABLE_TAILDROP=true"
+      ])
+      ++ (lib.optionals (cfg.disableUpstreamLogging) [
+        "TS_NO_LOGS_NO_SUPPORT=true"
       ]);
       # Restart tailscaled with a single `systemctl restart` at the
       # end of activation, rather than a `stop` followed by a later
