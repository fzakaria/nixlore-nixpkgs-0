From: =?utf-8?q?Dennis_Vestergaard_V=C3=A6rum?= <github@varum.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Fri, 23 Jan 2026 18:32:06 +0000
Message-ID: <483135.patch.0a20bb485d4f@nixpkgs.nixlore.dev>
In-Reply-To: <483135@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135/commits/0a20bb485d4f1e1cce474c7772b4bc34340063fa
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitea-actions-runner.nix                  | 98 +++++++++++++------
 1 file changed, 67 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 3f7643a941d0..817b8b0cb9bc 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -8,6 +8,7 @@
 
 let
   inherit (lib)
+    all
     any
     attrValues
     concatStringsSep
@@ -15,6 +16,7 @@ let
     hasInfix
     hasSuffix
     optionalAttrs
+    optionalString
     optionals
     literalExpression
     mapAttrs'
@@ -49,8 +51,13 @@ let
 
   tokenXorTokenFile =
     instance:
-    (instance.token == null && instance.tokenFile != null)
-    || (instance.token != null && instance.tokenFile == null);
+    builtins.length (
+      builtins.filter (x: x != null) [
+        instance.token
+        instance.tokenFile
+        instance.tokenCredentialFile
+      ]
+    ) == 1;
 in
 {
   meta.maintainers = with lib.maintainers; [
@@ -96,10 +103,31 @@ in
           tokenFile = mkOption {
             type = nullOr (either str path);
             default = null;
+            example = "/run/keys/gitea-runner.env";
             description = ''
               Path to an environment file, containing the `TOKEN` environment
               variable, that holds a token to register at the configured
               Gitea/Forgejo instance.
+
+              The file must be in systemd's `EnvironmentFile=` format, e.g. a
+              single line `TOKEN=<token>`.
+
+              For a file containing only the raw token, use
+              {option}`tokenCredentialFile` instead.
+            '';
+          };
+
+          tokenCredentialFile = mkOption {
+            type = nullOr path;
+            default = null;
+            example = "/run/secrets/forgejo-runner-token";
+            description = ''
+              Path to a file containing only the raw token to register at the
+              configured Gitea/Forgejo instance. The file is loaded via
+              systemd's `LoadCredential=` mechanism, so it only needs to be
+              readable by root at unit start.
+
+              Mutually exclusive with {option}`tokenFile`.
             '';
           };
 
@@ -173,8 +201,8 @@ in
   config = mkIf (cfg.instances != { }) {
     assertions = [
       {
-        assertion = any tokenXorTokenFile (attrValues cfg.instances);
-        message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
+        assertion = all tokenXorTokenFile (attrValues cfg.instances);
+        message = "Instances of gitea-actions-runner must set exactly one of `token`, `tokenFile`, or `tokenCredentialFile`.";
       }
       {
         assertion = wantsContainerRuntime -> hasDocker || hasPodman;
@@ -236,33 +264,38 @@ in
               RestartSec = 2;
 
               ExecStartPre = [
-                (pkgs.writeShellScript "gitea-register-runner-${name}" ''
-                  export INSTANCE_DIR="$STATE_DIRECTORY/${name}"
-                  mkdir -vp "$INSTANCE_DIR"
-                  cd "$INSTANCE_DIR"
-
-                  # force reregistration on changed labels
-                  export LABELS_FILE="$INSTANCE_DIR/.labels"
-                  export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
-                  export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
-
-                  if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED" != "$LABELS_CURRENT" ]; then
-                    # remove existing registration file, so that changing the labels forces a re-registration
-                    rm -v "$INSTANCE_DIR/.runner" || true
-
-                    # perform the registration
-                    ${cfg.package}/bin/act_runner register --no-interactive \
-                      --instance ${escapeShellArg instance.url} \
-                      --token "$TOKEN" \
-                      --name ${escapeShellArg instance.name} \
-                      --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
-                      --config ${configFile}
-
-                    # and write back the configured labels
-                    echo "$LABELS_WANTED" > "$LABELS_FILE"
-                  fi
-
-                '')
+                (pkgs.writeShellScript "gitea-register-runner-${name}" (
+                  (optionalString (instance.tokenCredentialFile != null) ''
+                    TOKEN="$(cat "$CREDENTIALS_DIRECTORY/token")"
+                  '')
+                  + ''
+                    export INSTANCE_DIR="$STATE_DIRECTORY/${name}"
+                    mkdir -vp "$INSTANCE_DIR"
+                    cd "$INSTANCE_DIR"
+
+                    # force reregistration on changed labels
+                    export LABELS_FILE="$INSTANCE_DIR/.labels"
+                    export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
+                    export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
+
+                    if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED" != "$LABELS_CURRENT" ]; then
+                      # remove existing registration file, so that changing the labels forces a re-registration
+                      rm -v "$INSTANCE_DIR/.runner" || true
+
+                      # perform the registration
+                      ${cfg.package}/bin/act_runner register --no-interactive \
+                        --instance ${escapeShellArg instance.url} \
+                        --token "$TOKEN" \
+                        --name ${escapeShellArg instance.name} \
+                        --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
+                        --config ${configFile}
+
+                      # and write back the configured labels
+                      echo "$LABELS_WANTED" > "$LABELS_FILE"
+                    fi
+
+                  ''
+                ))
               ];
               ExecStart = "${cfg.package}/bin/act_runner daemon --config ${configFile}";
               SupplementaryGroups =
@@ -275,6 +308,9 @@ in
             }
             // optionalAttrs (instance.tokenFile != null) {
               EnvironmentFile = instance.tokenFile;
+            }
+            // optionalAttrs (instance.tokenCredentialFile != null) {
+              LoadCredential = "token:${instance.tokenCredentialFile}";
             };
           };
       in
