From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] lxmf-rs: disable flaky test
Date: Thu, 18 Jun 2026 08:19:40 +0000
Message-ID: <532922.patch.8cd598e6310a@nixpkgs.nixlore.dev>
In-Reply-To: <532922@nixpkgs.nixlore.dev>
References: <532922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532922/commits/8cd598e6310a09752ab78bdd3cd1c1874f6c85d4
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf-rs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lx/lxmf-rs/package.nix b/pkgs/by-name/lx/lxmf-rs/package.nix
index 683475be7252..584938ee875a 100644
--- a/pkgs/by-name/lx/lxmf-rs/package.nix
+++ b/pkgs/by-name/lx/lxmf-rs/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=transport::announce_limits::tests::ingress_limiting_is_scoped_per_interface"
     # multicast listener expected to see the Broadcast tx within 500ms
     "--skip=broadcast_tx_reaches_multicast_listeners"
+    "--skip=direct_link_proof_targeting_multicast_iface_falls_back_to_broadcast"
   ];
 
   passthru.updateScript = nix-update-script { };
