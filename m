From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/rancher: remove k3s check-config
Date: Sat, 21 Feb 2026 21:34:43 +0000
Message-ID: <492870.patch.87847f671dbf@nixpkgs.nixlore.dev>
In-Reply-To: <492870@nixpkgs.nixlore.dev>
References: <492870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492870/commits/87847f671dbfde50a950477fdc9b08c640ba6e67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`k3s check config` fails due to the check script expecting
`IP_NF_FILTER`, `IP_NF_NAT` and `IP_NF_TARGET_MASQUERADE`. However,
these options are considered legacy in Linux 6.18 (the current default
in nixpkgs).

When/if upstream adapts the check script, it can be added to the tests
again.

(cherry picked from commit 35e3fdf5ca01b0b9cf790f7aaafb4e4fe663561a)
---
 nixos/tests/rancher/multi-node.nix  | 5 -----
 nixos/tests/rancher/single-node.nix | 3 ---
 2 files changed, 8 deletions(-)

diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
index 6e73d7996ecd..2e47db1f18e4 100644
--- a/nixos/tests/rancher/multi-node.nix
+++ b/nixos/tests/rancher/multi-node.nix
@@ -218,11 +218,6 @@ in
       # wait for the agent to show up
       server.wait_until_succeeds("kubectl get node agent")
 
-      ${lib.optionalString (rancherDistro == "k3s") ''
-        for m in machines:
-            m.succeed("k3s check-config")
-      ''}
-
       server.succeed("kubectl cluster-info")
       # Also wait for our service account to show up; it takes a sec
       server.wait_until_succeeds("kubectl get serviceaccount default")
diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix
index b59d5486b97c..44009a9b0276 100644
--- a/nixos/tests/rancher/single-node.nix
+++ b/nixos/tests/rancher/single-node.nix
@@ -84,9 +84,6 @@ in
       machine.wait_for_unit("${serviceName}")
       machine.succeed("kubectl cluster-info")
       machine.fail("sudo -u noprivs kubectl cluster-info")
-      ${lib.optionalString (rancherDistro == "k3s") ''
-        machine.succeed("k3s check-config")
-      ''}
 
       # Also wait for our service account to show up; it takes a sec
       machine.wait_until_succeeds("kubectl get serviceaccount default")
