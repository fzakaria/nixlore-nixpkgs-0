From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rancher: fix multi node test
Date: Tue, 31 Mar 2026 08:20:18 +0000
Message-ID: <505225.patch.113f9f04fc86@nixpkgs.nixlore.dev>
In-Reply-To: <505225@nixpkgs.nixlore.dev>
References: <505225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505225/commits/113f9f04fc86094d70074934e5b421d51205d96e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rancher/multi-node.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
index 2e47db1f18e4..d44884e5002e 100644
--- a/nixos/tests/rancher/multi-node.nix
+++ b/nixos/tests/rancher/multi-node.nix
@@ -224,7 +224,7 @@ in
 
       # Now create a pod on each node via a daemonset and verify they can talk to each other.
       server.succeed("kubectl apply -f ${networkTestDaemonset}")
-      server.wait_until_succeeds(f'[ "$(kubectl get ds test -o json | jq .status.numberReady)" -eq {len(machines)} ]')
+      server.wait_until_succeeds("kubectl rollout status daemonset test")
 
       # Get pod IPs
       pods = server.succeed("kubectl get po -o json | jq '.items[].metadata.name' -r").splitlines()
