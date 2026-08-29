From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea-actions-runner: re-register on changed url or config file
Date: Sat, 29 Aug 2026 13:47:25 +0000
Message-ID: <557697.patch.24dba7e6dc6d@nixpkgs.nixlore.dev>
In-Reply-To: <557697@nixpkgs.nixlore.dev>
References: <557697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557697/commits/24dba7e6dc6d9da5e3b0b2ba0a4b17d046fd6ffa
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitea-actions-runner.nix                  | 30 ++++++++-----------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 28c500f63608..589e282b2c62 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -240,29 +240,25 @@ in
                   mkdir -vp "$INSTANCE_DIR"
                   cd "$INSTANCE_DIR"
 
-                  # force reregistration on changed token or labels
-                  export TOKEN_HASH_FILE="$INSTANCE_DIR/.token-hash"
-                  export TOKEN_HASH_CURRENT="$(printf '%s' "$TOKEN" | sha256sum | cut -d' ' -f1)"
-                  export TOKEN_HASH_STORED="$(cat "$TOKEN_HASH_FILE" 2>/dev/null || echo "")"
-                  export LABELS_FILE="$INSTANCE_DIR/.labels"
-                  export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
-                  export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
+                  REGISTER_ARGS=( "--instance=${escapeShellArg instance.url}" \
+                      "--token=$TOKEN" \
+                      "--name=${escapeShellArg instance.name}" \
+                      "--labels=${escapeShellArg (concatStringsSep "," instance.labels)}" \
+                      "--config=${configFile}" )
 
-                  if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED" != "$LABELS_CURRENT" ] || [ "$TOKEN_HASH_CURRENT" != "$TOKEN_HASH_STORED" ]; then
+                  # force re-registration on changed args
+                  REGISTER_ARGS_HASH_CURRENT="$(printf '%s' "''${REGISTER_ARGS[@]}" | sha256sum | cut -d' ' -f1)"]
+                  REGISTER_ARGS_HASH_FILE="$INSTANCE_DIR/.args-hash"
+                  REGISTER_ARGS_HASH_STORED="$(cat $REGISTER_ARGS_HASH_FILE 2>/dev/null || echo "")"
+
+                  if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$REGISTER_ARGS_HASH_CURRENT" != "$REGISTER_ARGS_HASH_STORED" ]; then
                     # remove existing registration file, so that changing the token or labels forces a re-registration
                     rm -v "$INSTANCE_DIR/.runner" || true
 
                     # perform the registration
-                    ${getExe cfg.package} register --no-interactive \
-                      --instance ${escapeShellArg instance.url} \
-                      --token "$TOKEN" \
-                      --name ${escapeShellArg instance.name} \
-                      --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
-                      --config ${configFile}
-
+                    ${getExe cfg.package} register --no-interactive ''${REGISTER_ARGS[@]}
                     # and write back the configured labels and token hash
-                    printf '%s' "$TOKEN_HASH_CURRENT" > "$TOKEN_HASH_FILE"
-                    echo "$LABELS_WANTED" > "$LABELS_FILE"
+                    printf '%s' "$REGISTER_ARGS_HASH_CURRENT" > "$REGISTER_ARGS_HASH_FILE"
                   fi
 
                 '')
