From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus: handle networking.firewall.backend in firewall assertion
Date: Mon, 01 Dec 2025 14:57:26 +0000
Message-ID: <466846.patch.d70d588323f1@nixpkgs.nixlore.dev>
In-Reply-To: <466846@nixpkgs.nixlore.dev>
References: <466846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466846/commits/d70d588323f1aed8fde80a4f3636401d5cc0265d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently one can enable the nftables backend without enabling nftables

(cherry picked from commit 4884b1706f3355303aa12113cd2ceadca7ae6fe9)
---
 nixos/modules/virtualisation/incus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 47483b84872d..e1283afe8ad9 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -288,7 +288,7 @@ in
         assertion =
           !(
             config.networking.firewall.enable
-            && !config.networking.nftables.enable
+            && !(config.networking.nftables.enable || config.networking.firewall.backend == "nftables")
             && config.virtualisation.incus.enable
           );
         message = "Incus on NixOS is unsupported using iptables. Set `networking.nftables.enable = true;`";
