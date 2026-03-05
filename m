From: "sebastianpetrovski" <hello@sebastianpetrovski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/litellm: format module
Date: Thu, 05 Mar 2026 23:17:03 +0000
Message-ID: <497015.patch.611c17356324@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015/commits/611c173563245fe9db8921aad46017e191406520
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/litellm.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 3adea54e4654..4dee38e81735 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -137,15 +137,14 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      environment =
-        {
-          # LiteLLM will try to "restructure" (rewrite) its packaged UI files on startup
-          # to support extensionless routes (e.g. `/ui/login`). In Nix builds the packaged
-          # UI lives in the read-only Nix store, so point it at a writable runtime path.
-          LITELLM_NON_ROOT = "true";
-          LITELLM_UI_PATH = "${cfg.stateDir}/ui";
-        }
-        // cfg.environment;
+      environment = {
+        # LiteLLM will try to "restructure" (rewrite) its packaged UI files on startup
+        # to support extensionless routes (e.g. `/ui/login`). In Nix builds the packaged
+        # UI lives in the read-only Nix store, so point it at a writable runtime path.
+        LITELLM_NON_ROOT = "true";
+        LITELLM_UI_PATH = "${cfg.stateDir}/ui";
+      }
+      // cfg.environment;
 
       serviceConfig =
         let
@@ -155,7 +154,10 @@ in
           ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
           EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
           WorkingDirectory = cfg.stateDir;
-          StateDirectory = [ "litellm" "litellm/ui" ];
+          StateDirectory = [
+            "litellm"
+            "litellm/ui"
+          ];
           RuntimeDirectory = "litellm";
           RuntimeDirectoryMode = "0755";
           PrivateTmp = true;
