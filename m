From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ipfs-cluster: skip flaky test
Date: Tue, 07 Oct 2025 14:04:35 +0000
Message-ID: <449514.patch.cabae239bc36@nixpkgs.nixlore.dev>
In-Reply-To: <449514@nixpkgs.nixlore.dev>
References: <449514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449514/commits/cabae239bc369cd0bcf62e36e972d44a8257face
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipfs-cluster/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ip/ipfs-cluster/package.nix b/pkgs/by-name/ip/ipfs-cluster/package.nix
index a9798cb3469a..c4c0f6b7407e 100644
--- a/pkgs/by-name/ip/ipfs-cluster/package.nix
+++ b/pkgs/by-name/ip/ipfs-cluster/package.nix
@@ -17,6 +17,18 @@ buildGo124Module (finalAttrs: {
     hash = "sha256-mdLrLiRNudpQ8i0lvwoNAqhSWJ8VMEC1ZRxXHWHpqLY=";
   };
 
+  checkFlags =
+    let
+      skippedTests = [
+        # Flaky test, sometimes fails with:
+        # --- FAIL: TestClustersPeerAddInUnhealthyCluster (7.58s)
+        #     peer_manager_test.go:247: failed to dial: failed to dial QmSookyjcPhxchnHeo2jtssHqe8zdmhgEQiY61yUcWjWp5: all dials failed
+        #           * [/ip4/127.0.0.1/tcp/46571] dial backoff
+        "TestClustersPeerAddInUnhealthyCluster"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   __darwinAllowLocalNetworking = true; # required for tests
 
   meta = with lib; {
