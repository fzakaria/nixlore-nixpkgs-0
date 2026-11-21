From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: reject the nftables package with the iptables backend
Date: Sat, 21 Nov 2026 13:47:11 +0000
Message-ID: <591321.patch.1dcb5dfd0d04@nixpkgs.nixlore.dev>
In-Reply-To: <591321@nixpkgs.nixlore.dev>
References: <591321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591321/commits/1dcb5dfd0d04e34bab4d54ca29abfefd73ebc76a
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/firewall-iptables.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index 36b4cfc6f9b7..8d224da048d9 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -328,6 +328,14 @@ in
         assertion = cfg.checkReversePath == false || kernelHasRPFilter;
         message = "This kernel does not support rpfilter";
       }
+      {
+        # networking.firewall.package defaults to pkgs.nftables when networking.nftables.enable
+        # is set. That package has no iptables binary, so firewall-start would fail and leave
+        # the host unfiltered.
+        assertion =
+          lib.getName cfg.package != "nftables" || lib.any (p: lib.getName p == "iptables") cfg.extraPackages;
+        message = "The iptables firewall backend runs iptables, but networking.firewall.package is the nftables package, which has no iptables binary. It is the default when networking.nftables.enable is set. Add pkgs.iptables to networking.firewall.extraPackages, or use the nftables backend.";
+      }
     ];
 
     networking.firewall.checkReversePath = lib.mkIf (!kernelHasRPFilter) (lib.mkDefault false);
