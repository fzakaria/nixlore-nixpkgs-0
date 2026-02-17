From: "David Fairbrother" <DavidFair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qemu-guest-agent: Change to minimal guest-agent package
Date: Tue, 17 Feb 2026 19:55:28 +0000
Message-ID: <491484.patch.b8c18cffff7a@nixpkgs.nixlore.dev>
In-Reply-To: <491484@nixpkgs.nixlore.dev>
References: <491484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491484/commits/b8c18cffff7aafc236f9bda439d68570406c0387
X-GitHub-Login: DavidFair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the guest agent to point to the new qemu_ga target. This implicitly brings
the number of dependencies down by ~1750, including dropping x265 and SDL libs during
compile time. See previous commit for more details.

Tested using a qemu_kvm VM where the guest agent continued to run after switch
and reboot without any issues.
---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index aa66f7b682ad..bad45872a722 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -18,7 +18,7 @@ in
       default = false;
       description = "Whether to enable the qemu guest agent.";
     };
-    package = mkPackageOption pkgs [ "qemu_kvm" "ga" ] { };
+    package = mkPackageOption pkgs [ "qemu_ga" "ga" ] { };
   };
 
   config = mkIf cfg.enable (mkMerge [
