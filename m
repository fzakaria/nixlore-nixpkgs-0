From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gitea-actions-runner: let systemd create instance directory
Date: Wed, 02 Sep 2026 05:57:36 +0000
Message-ID: <559010.patch.d4db3770d1a9@nixpkgs.nixlore.dev>
In-Reply-To: <559010@nixpkgs.nixlore.dev>
References: <559010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559010/commits/d4db3770d1a96f66029cbb78a8f884346ffbf171
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitea-actions-runner.nix                     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 3e2c61af9e41..32d809047a3d 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -217,6 +217,9 @@ in
               }
               // {
                 HOME = "/var/lib/gitea-runner/${name}";
+                INSTANCE_DIR = "/var/lib/gitea-runner/${name}";
+                TOKEN_HASH_FILE = "/var/lib/gitea-runner/${name}/.token-hash";
+                LABELS_FILE = "/var/lib/gitea-runner/${name}/.labels";
               };
             path =
               with pkgs;
@@ -227,8 +230,11 @@ in
             serviceConfig = {
               DynamicUser = true;
               User = "gitea-runner";
-              StateDirectory = "gitea-runner";
-              WorkingDirectory = "-/var/lib/gitea-runner/${name}";
+              StateDirectory = [
+                "gitea-runner"
+                "gitea-runner/${name}"
+              ];
+              WorkingDirectory = "/var/lib/gitea-runner/${name}";
 
               # gitea-runner might fail when gitea is restarted during upgrade.
               Restart = "on-failure";
@@ -236,15 +242,9 @@ in
 
               ExecStartPre = [
                 (pkgs.writeShellScript "gitea-register-runner-${name}" ''
-                  export INSTANCE_DIR="$STATE_DIRECTORY/${name}"
-                  mkdir -vp "$INSTANCE_DIR"
-                  cd "$INSTANCE_DIR"
-
                   # force reregistration on changed token or labels
-                  export TOKEN_HASH_FILE="$INSTANCE_DIR/.token-hash"
                   export TOKEN_HASH_CURRENT="$(printf '%s' "$TOKEN" | sha256sum | cut -d' ' -f1)"
                   export TOKEN_HASH_STORED="$(cat "$TOKEN_HASH_FILE" 2>/dev/null || echo "")"
-                  export LABELS_FILE="$INSTANCE_DIR/.labels"
                   export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
                   export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
 
