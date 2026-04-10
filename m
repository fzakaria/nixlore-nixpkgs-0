From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: fixes login not working properly on first login
Date: Fri, 10 Apr 2026 17:07:57 +0000
Message-ID: <508681.patch.8f2a297e71d8@nixpkgs.nixlore.dev>
In-Reply-To: <508681@nixpkgs.nixlore.dev>
References: <508681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508681/commits/8f2a297e71d8d07b4f6eb92b3452ea4a7004c2b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the netbird client is initially started, the first status
command will return a seemingly normal output which contains
`Peers 0/0 Connected`. This is treated as if already logged in,
which is not the case, as a subsequent status command will
display the `NeedsLogin` message. This PR fixes that, by
checking for `: Connected`, which is used in e.g. `Managament: Connected`,

(cherry picked from commit a7d4d7418ba835b695de85e4d82c2ec9423ba146)
---
 nixos/modules/services/networking/netbird.nix | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 5c1dd50a30b4..1ca437b904f5 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -748,35 +748,25 @@ in
             };
 
             environment.NB_SETUP_KEY_FILE = "%d/setup-key";
-            /*
-              might want to do something similar to the docker entrypoint (watching log messages) instead
-              see https://github.com/netbirdio/netbird/blob/dc30dcacce4c322502975f1f491e6774efd7e1e9/client/netbird-entrypoint.sh
-            */
+
             script = ''
               set -x
-              # uses a file on a `tmpfs`, because variable updates get lost in the loop
-              status_file="/tmp/status.txt"
 
-              refresh_status() {
-                '${lib.getExe client.wrapper}' status &>"$status_file" || :
-              }
-
-              print_short_setup_key() {
-                cut -b1-8 <"$NB_SETUP_KEY_FILE"
+              get_status() {
+                '${lib.getExe client.wrapper}' status 2>&1 || :
               }
 
               main() {
-                refresh_status
-                <"$status_file" sed 's/^/STATUS:PRE-CONNECT : /g'
-
-                until refresh_status && <"$status_file" grep --quiet 'Connected\|NeedsLogin' ; do
+                # grep for `: Connected` as well, as `Connected` appears other
+                # places even when not connected, and before NeedsLogin
+                until get_status | grep --quiet ': Connected\|NeedsLogin' ; do
                   sleep 1
                 done
-                <"$status_file" sed 's/^/STATUS:POST-CONNECT: /g'
 
-                if <"$status_file" grep --quiet 'NeedsLogin' ; then
-                  echo "Using Setup Key File with key: $(print_short_setup_key)" >&2
-                  '${lib.getExe client.wrapper}' up --setup-key-file="$NB_SETUP_KEY_FILE"
+                if get_status | grep --quiet 'NeedsLogin' ; then
+                  # setup key is in $NB_SETUP_KEY_FILE, and is
+                  # automatically picked up by the cli
+                  '${lib.getExe client.wrapper}' up
                 fi
               }
 
