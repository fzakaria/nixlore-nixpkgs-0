From: "Noah Biewesch" <dev@noahbiewesch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: add networkRetries option for network probing
Date: Tue, 11 Aug 2026 18:51:22 +0000
Message-ID: <551578.patch.07ebf5fe5c61@nixpkgs.nixlore.dev>
In-Reply-To: <551578@nixpkgs.nixlore.dev>
References: <551578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551578/commits/07ebf5fe5c61b0fe5cfb2d5b97746bd49f807890
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the system.autoUpgrade.networkRetries option for network probing
with exponential backoff to prevent immediate failures when waking up
from suspend or booting without network.

Closes: https://github.com/NixOS/nixpkgs/issues/73945
---
 nixos/modules/tasks/auto-upgrade.nix | 56 +++++++++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 7028c0be444d..754ee5e14012 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -193,6 +193,18 @@ in
         '';
       };
 
+      networkRetries = lib.mkOption {
+        type = lib.types.ints.unsigned;
+        default = 6;
+        example = 0;
+        description = ''
+          Number of network connectivity probe attempts with exponential
+          backoff.
+
+          Setting this to `0` disables network probing.
+        '';
+      };
+
     };
 
   };
@@ -237,7 +249,49 @@ in
         cfg.runGarbageCollection && config.nix.enable
       ) "nix-gc.service";
 
-      serviceConfig.Type = "oneshot";
+      serviceConfig = {
+        ExecStartPre = lib.mkIf (cfg.networkRetries > 0) (
+          lib.getExe (
+            pkgs.writeShellApplication {
+              name = "nixos-upgrade-wait-network";
+              runtimeEnv.max_retries = cfg.networkRetries;
+
+              runtimeInputs = [
+                config.nix.package
+                pkgs.curl
+              ];
+
+              text = ''
+                sleep=1
+
+                for ((current_retries = 1; current_retries <= max_retries; current_retries++)); do
+                  if ${
+                    if cfg.flake != null then
+                      "nix --extra-experimental-features 'nix-command flakes' flake metadata ${lib.escapeShellArg (lib.head (lib.splitString "#" cfg.flake))}"
+                    else
+                      "curl --fail --location ${
+                        if cfg.channel != null then lib.escapeShellArg cfg.channel else "https://channels.nixos.org"
+                      }"
+                  } >/dev/null 2>&1; then
+                    exit 0
+                  fi
+
+                  if ((current_retries < max_retries)); then
+                    echo "warning: network endpoint unreachable; retrying in ''${sleep}s (attempt $current_retries/$max_retries)..."
+                    sleep "$sleep"
+                    ((sleep *= 2))
+                  fi
+                done
+
+                echo "error: network endpoint unreachable after $max_retries attempts"
+                exit 1
+              '';
+            }
+          )
+        );
+
+        Type = "oneshot";
+      };
 
       environment =
         config.nix.envVars
