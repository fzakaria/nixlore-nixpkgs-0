From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: wait for control server before autoconnect exits
Date: Wed, 18 Nov 2026 07:33:45 +0000
Message-ID: <589795.patch.f7b38629a385@nixpkgs.nixlore.dev>
In-Reply-To: <589795@nixpkgs.nixlore.dev>
References: <589795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589795/commits/f7b38629a38525577b69a8193892ac1f5750d655
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../modules/services/networking/tailscale.nix | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 4e1e6659b8cf..26c43ed8d824 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -203,6 +203,7 @@ in
       after = [ "tailscaled.service" ];
       wants = [ "tailscaled.service" ];
       wantedBy = [ "tailscaled.service" ];
+      partOf = [ "tailscaled.service" ];
       serviceConfig = {
         Type = "notify";
       };
@@ -223,12 +224,22 @@ in
         in
         # bash
         ''
+          # With a netmap cached on disk, tailscaled reports Running before the
+          # control server has accepted the node, and stays Running if control
+          # then asks for a login. Self.Online is only true while a map poll to
+          # control is live, and AuthURL is set once control asks for a login.
           getState() {
-            tailscale status --json --peers=false | jq -r '.BackendState'
+            tailscale status --json --peers=false | jq -r '
+              if (.AuthURL // "") != "" then "NeedsLogin"
+              elif .BackendState == "Running" and (.Self.Online | not) then "RunningFromCache"
+              else .BackendState end'
           }
 
           lastState=""
-          while state="$(getState)"; do
+          while true; do
+            # `tailscale status` fails while tailscaled restarts. Keep polling:
+            # the unit may already be ready and is then not started again.
+            state="$(getState)" || state="Unavailable"
             if [[ "$state" != "$lastState" ]]; then
               # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
               case "$state" in
@@ -241,6 +252,12 @@ in
                   systemd-notify --ready
                   exit 0
                   ;;
+                RunningFromCache)
+                  # Ready, so offline boots are not held up, but keep watching
+                  # until control confirms the node or asks for a login.
+                  echo "Tailscale is running from cached state, waiting for the control server"
+                  systemd-notify --ready
+                  ;;
                 *)
                   echo "Waiting for Tailscale State = Running or systemd timeout"
                   ;;
