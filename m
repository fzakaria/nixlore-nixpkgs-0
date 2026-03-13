From: "Kiskae" <546681+Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels.linux_zen: fix config
Date: Fri, 13 Mar 2026 17:31:30 +0000
Message-ID: <499620.patch.93b2a2800e08@nixpkgs.nixlore.dev>
In-Reply-To: <499620@nixpkgs.nixlore.dev>
References: <499620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499620/commits/93b2a2800e0806e7ad44b6b1fd6641af686a131a
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of https://github.com/NixOS/nixpkgs/commit/b215ccdf1cc7a8d87167fb775097ffa738a888fe the `PREEMPT_LAZY` configuration gets picked instead of `PREEMPT`, causing a build failure.
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 97089cece8a3..34fd1cd5e491 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -71,6 +71,7 @@ let
             # Preempt (low-latency)
             PREEMPT = mkKernelOverride yes;
             PREEMPT_VOLUNTARY = mkKernelOverride no;
+            PREEMPT_LAZY = mkKernelOverride no;
 
             # Preemptible tree-based hierarchical RCU
             TREE_RCU = yes;
