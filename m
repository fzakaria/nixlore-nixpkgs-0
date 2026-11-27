From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alloy: add checkConfigFlags option
Date: Fri, 27 Nov 2026 22:40:02 +0000
Message-ID: <594364.patch.7f30ab0276fa@nixpkgs.nixlore.dev>
In-Reply-To: <594364@nixpkgs.nixlore.dev>
References: <594364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594364/commits/7f30ab0276fa67a20feb4b6dc74ffd0ccc63e829
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the config check, users might need to configure additional
flags to pass to `alloy validate` such as `--stability.level` to pass
validation.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/monitoring/alloy.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/alloy.nix b/nixos/modules/services/monitoring/alloy.nix
index a1b7f8b43362..30ec41dee5f1 100644
--- a/nixos/modules/services/monitoring/alloy.nix
+++ b/nixos/modules/services/monitoring/alloy.nix
@@ -43,7 +43,7 @@ let
         nativeBuildInputs = [ cfg.package ];
       }
       ''
-        alloy validate ${checkSource}
+        alloy validate ${lib.escapeShellArgs cfg.checkConfigFlags} ${checkSource}
         touch $out
       '';
 in
@@ -110,6 +110,21 @@ in
       '';
     };
 
+    checkConfigFlags = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      example = [
+        "--stability.level=experimental"
+        "--config.format=promtail"
+      ];
+      description = ''
+        Extra command-line flags passed to {command}`alloy validate` when
+        {option}`services.alloy.checkConfig` is enabled.
+
+        See <https://grafana.com/docs/alloy/latest/reference/cli/validate/>
+      '';
+    };
+
     environmentFile = lib.mkOption {
       type = with lib.types; nullOr path;
       default = null;
