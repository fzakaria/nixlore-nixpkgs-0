From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/netbird: retry the automated login after LoginFailed
Date: Sun, 22 Nov 2026 12:53:13 +0000
Message-ID: <591723.patch.ea659de1d0af@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723/commits/ea659de1d0af07398d85ed21d635f17ac9f4000e
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/netbird.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..4f4ae40677b5 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -752,6 +752,9 @@ in
             serviceConfig = {
               Type = "oneshot";
               RemainAfterExit = true;
+              # give up eventually, so a login that never succeeds
+              # cannot hold `nixos-rebuild switch` forever
+              TimeoutStartSec = mkDefault "10min";
 
               LoadCredential = [ "setup-key:${client.login.setupKeyFile}" ];
             };
@@ -768,15 +771,21 @@ in
               main() {
                 # grep for `: Connected` as well, as `Connected` appears other
                 # places even when not connected, and before NeedsLogin
-                until get_status | grep --quiet ': Connected\|NeedsLogin' ; do
+                # after a failed `up` the daemon reports LoginFailed instead
+                # of NeedsLogin, which needs another `up` just the same
+                until get_status | grep --quiet ': Connected\|NeedsLogin\|LoginFailed' ; do
                   sleep 1
                 done
 
-                if get_status | grep --quiet 'NeedsLogin' ; then
+                until get_status | grep --quiet ': Connected' ; do
                   # setup key is in $NB_SETUP_KEY_FILE, and is
                   # automatically picked up by the cli
-                  '${lib.getExe client.wrapper}' up
-                fi
+                  if '${lib.getExe client.wrapper}' up ; then
+                    break
+                  fi
+                  echo "netbird up failed, retrying in 15 seconds" >&2
+                  sleep 15
+                done
               }
 
               main "$@"
