From: "Sim-hu" <gisa0142@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntfy-sh: add credentialsFile option for runtime secrets
Date: Sun, 22 Mar 2026 12:49:10 +0000
Message-ID: <502194.patch.d29becf34498@nixpkgs.nixlore.dev>
In-Reply-To: <502194@nixpkgs.nixlore.dev>
References: <502194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502194/commits/d29becf34498023ab48ea6229f948dde5ea0e46c
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a credentialsFile option that allows merging a YAML file
containing secrets with the main config at runtime via ExecStartPre.

This enables sops-nix and agenix users to provide secrets like
smtp-sender-pass or web-push-private-key without putting them
in the Nix store.

Closes #352461
---
 nixos/modules/services/misc/ntfy-sh.nix | 31 ++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 8e10576f54e4..7d47c6b7e1e2 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -73,11 +73,26 @@ in
         This can be used to pass secrets such as creating declarative users or token without putting them in the Nix store.
       '';
     };
+
+    credentialsFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/ntfy-secrets.yml";
+      description = ''
+        Path to a YAML file to be merged with the settings at runtime.
+        Useful for secrets that should not be stored in the Nix store,
+        such as `smtp-sender-pass` or `web-push-private-key`.
+
+        Works with secret management tools like sops-nix and agenix.
+      '';
+    };
   };
 
   config =
     let
       configuration = settingsFormat.generate "server.yml" cfg.settings;
+      runtimeConfig = "/run/ntfy-sh/server.yml";
+      hasCredentials = cfg.credentialsFile != null;
     in
     lib.mkIf cfg.enable {
       # to configure access control via the cli
@@ -100,8 +115,11 @@ in
         after = [ "network.target" ];
 
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
+          ExecStart = "${cfg.package}/bin/ntfy serve -c ${
+            if hasCredentials then runtimeConfig else "${configuration}"
+          }";
           User = cfg.user;
+          RuntimeDirectory = lib.mkIf hasCredentials "ntfy-sh";
           StateDirectory = "ntfy-sh";
 
           DynamicUser = true;
@@ -122,6 +140,17 @@ in
           # Upstream Recommendation
           LimitNOFILE = 20500;
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+          ExecStartPre = lib.mkIf hasCredentials [
+            (
+              "+"
+              + pkgs.writeShellScript "ntfy-sh-prestart" ''
+                ${pkgs.yq-go}/bin/yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
+                  ${configuration} '${cfg.credentialsFile}' \
+                  | install -m 600 -o '${cfg.user}' /dev/stdin ${runtimeConfig}
+              ''
+            )
+          ];
         };
       };
 
