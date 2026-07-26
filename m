From: "nemoola" <144327005+nemoola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tailscale: move wait-online timeout to the base module
Date: Sun, 26 Jul 2026 16:48:39 +0000
Message-ID: <546003.patch.f80d015cc2ea@nixpkgs.nixlore.dev>
In-Reply-To: <546003@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003/commits/f80d015cc2ea6a97f15cf1b01f45c27ba27fc48a
X-GitHub-Login: nemoola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/modules/services/networking/tailscale-serve.nix | 3 ---
 nixos/modules/services/networking/tailscale.nix       | 3 +++
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
index 71bd635f714d..54423d44d300 100644
--- a/nixos/modules/services/networking/tailscale-serve.nix
+++ b/nixos/modules/services/networking/tailscale-serve.nix
@@ -122,9 +122,6 @@ in
       }
     ];
 
-    # The upstream oneshot has no timeout and can otherwise block boot indefinitely.
-    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = lib.mkDefault "90s";
-
     systemd.services.tailscale-serve = {
       description = "Tailscale Serve Configuration";
 
diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 4e1e6659b8cf..0f68ae2aa006 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -199,6 +199,9 @@ in
       stopIfChanged = false;
     };
 
+    # The upstream oneshot has no start timeout and can block dependent units indefinitely.
+    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = mkDefault "90s";
+
     systemd.services.tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
       after = [ "tailscaled.service" ];
       wants = [ "tailscaled.service" ];
