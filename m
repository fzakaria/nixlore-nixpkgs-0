From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kubo: readable curl output
Date: Tue, 24 Mar 2026 06:24:22 +0000
Message-ID: <502944.patch.9cd19c6bc5bc@nixpkgs.nixlore.dev>
In-Reply-To: <502944@nixpkgs.nixlore.dev>
References: <502944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502944/commits/9cd19c6bc5bcf4d85a36c42acd1147bdbe272bdc
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The progress output really messes with the nix log.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/kubo/kubo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kubo/kubo.nix b/nixos/tests/kubo/kubo.nix
index c43bfee4333e..41627e6c4c50 100644
--- a/nixos/tests/kubo/kubo.nix
+++ b/nixos/tests/kubo/kubo.nix
@@ -56,7 +56,7 @@
 
     with subtest("Socket activation for the Gateway"):
         machine.succeed(
-            f"curl 'http://127.0.0.1:8080/ipfs/{ipfs_hash.strip()}' | grep fnord2"
+            f"curl -s 'http://127.0.0.1:8080/ipfs/{ipfs_hash.strip()}' | grep fnord2"
         )
 
     with subtest("Setting dataDir works properly with the hardened systemd unit"):
