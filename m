From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: pass auth key to tailscale up as a file
Date: Wed, 18 Nov 2026 07:33:31 +0000
Message-ID: <589793.patch.ad0e93b35af6@nixpkgs.nixlore.dev>
In-Reply-To: <589793@nixpkgs.nixlore.dev>
References: <589793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589793/commits/ad0e93b35af6b3db53f76c142ff7edd154e5c82d
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/networking/tailscale.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 4e1e6659b8cf..a7153906991a 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -205,6 +205,8 @@ in
       wantedBy = [ "tailscaled.service" ];
       serviceConfig = {
         Type = "notify";
+        RuntimeDirectory = "tailscaled-autoconnect";
+        RuntimeDirectoryMode = "0700";
       };
       path = [
         cfg.package
@@ -234,7 +236,10 @@ in
               case "$state" in
                 NeedsLogin|NeedsMachineAuth|Stopped)
                   echo "Server needs authentication, sending auth key"
-                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
+                  # Hand the key over as a file, so it never appears in argv,
+                  # where `ps` shows it and `tailscale up` echoes it on errors.
+                  (umask 077; printf '%s%s' "$(<${escapeShellArg cfg.authKeyFile})" ${escapeShellArg params} >"$RUNTIME_DIRECTORY/auth-key")
+                  tailscale up --auth-key "file:$RUNTIME_DIRECTORY/auth-key" ${escapeShellArgs cfg.extraUpFlags}
                   ;;
                 Running)
                   echo "Tailscale is running"
