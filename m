From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: fix tailscale up when using extraSetFlags
Date: Fri, 14 Nov 2025 01:26:54 +0000
Message-ID: <461429.patch.ac61c5a79b77@nixpkgs.nixlore.dev>
In-Reply-To: <461429@nixpkgs.nixlore.dev>
References: <461429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461429/commits/ac61c5a79b7753af40e148131c694a820f4deaf5
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 402cb68295c3..ece83d4679be 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -213,7 +213,7 @@ in
             if [[ "$state" != "$lastState" ]]; then
               # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
               case "$state" in
-                NeedsLogin|NeedsMachineAuth|Stopped)
+                NeedsLogin)
                   echo "Server needs authentication, sending auth key"
                   tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
                   ;;
@@ -222,6 +222,9 @@ in
                   systemd-notify --ready
                   exit 0
                   ;;
+                Stopped)
+                  tailscale up
+                  ;;
                 *)
                   echo "Waiting for Tailscale State = Running or systemd timeout"
                   ;;
