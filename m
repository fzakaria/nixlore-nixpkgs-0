From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rancher: wait for all nodes to be ready in multi node test
Date: Wed, 06 May 2026 08:23:21 +0000
Message-ID: <517221.patch.ec5b233eb9ec@nixpkgs.nixlore.dev>
In-Reply-To: <517221@nixpkgs.nixlore.dev>
References: <517221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517221/commits/ec5b233eb9ec2a99e4a19010db8bc6eeb169f76f
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without waiting, the rollout of the test daemonset may succeed
pre-maturely because only nodes that are ready are considered for
rollout.
---
 nixos/tests/rancher/multi-node.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
index d44884e5002e..6e5584f0cd7a 100644
--- a/nixos/tests/rancher/multi-node.nix
+++ b/nixos/tests/rancher/multi-node.nix
@@ -222,6 +222,11 @@ in
       # Also wait for our service account to show up; it takes a sec
       server.wait_until_succeeds("kubectl get serviceaccount default")
 
+      # Wait for all nodes to be ready
+      server.succeed("kubectl wait --timeout=-1s --for=condition=Ready node/server")
+      server.succeed("kubectl wait --timeout=-1s --for=condition=Ready node/server2")
+      server.succeed("kubectl wait --timeout=-1s --for=condition=Ready node/agent")
+
       # Now create a pod on each node via a daemonset and verify they can talk to each other.
       server.succeed("kubectl apply -f ${networkTestDaemonset}")
       server.wait_until_succeeds("kubectl rollout status daemonset test")
