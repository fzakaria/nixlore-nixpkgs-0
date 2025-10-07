From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ipfs-cluster: fix tests on Darwin with "sandbox = true"
Date: Tue, 07 Oct 2025 14:04:33 +0000
Message-ID: <449514.patch.0882e1545d34@nixpkgs.nixlore.dev>
In-Reply-To: <449514@nixpkgs.nixlore.dev>
References: <449514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449514/commits/0882e1545d34db88b11aeb17f62509f639cdf4bf
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipfs-cluster/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/ipfs-cluster/package.nix b/pkgs/by-name/ip/ipfs-cluster/package.nix
index b675a81965a0..6f27475f944d 100644
--- a/pkgs/by-name/ip/ipfs-cluster/package.nix
+++ b/pkgs/by-name/ip/ipfs-cluster/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
     hash = "sha256-mdLrLiRNudpQ8i0lvwoNAqhSWJ8VMEC1ZRxXHWHpqLY=";
   };
 
+  __darwinAllowLocalNetworking = true; # required for tests
+
   meta = with lib; {
     description = "Allocate, replicate, and track Pins across a cluster of IPFS daemons";
     homepage = "https://ipfscluster.io";
