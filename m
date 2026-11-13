From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/services.qemuGuest: use mkEnableOption
Date: Fri, 13 Nov 2026 15:22:02 +0000
Message-ID: <587724.patch.df7d1d7a9c1e@nixpkgs.nixlore.dev>
In-Reply-To: <587724@nixpkgs.nixlore.dev>
References: <587724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587724/commits/df7d1d7a9c1e9136494f84e5e1bd546ae6421349
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 4c04811881d4..02085a7f5934 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -14,11 +14,7 @@ in
   meta.maintainers = [ lib.maintainers.quantenzitrone ];
 
   options.services.qemuGuest = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Whether to enable the qemu guest agent.";
-    };
+    enable = lib.mkEnableOption "the qemu guest agent";
     package = mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
   };
 
