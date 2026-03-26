From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rancher: fix warnings/assertions being silently dropped
Date: Thu, 26 Mar 2026 05:57:21 +0000
Message-ID: <503608.patch.ee800e8f601a@nixpkgs.nixlore.dev>
In-Reply-To: <503608@nixpkgs.nixlore.dev>
References: <503608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503608/commits/ee800e8f601ad1c5d9c363b0957b841dc77bbea9
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.recursiveUpdate overwrites lists instead of merging them,
causing base module warnings and assertions to be silently dropped
by k3s.nix and rke2.nix. Replace with lib.mkMerge which properly
concatenates lists through the NixOS module system.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 nixos/modules/services/cluster/rancher/k3s.nix  | 14 ++++++--------
 nixos/modules/services/cluster/rancher/rke2.nix | 14 ++++++--------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/cluster/rancher/k3s.nix b/nixos/modules/services/cluster/rancher/k3s.nix
index 0a8a1fc2be7b..b92f11b72228 100644
--- a/nixos/modules/services/cluster/rancher/k3s.nix
+++ b/nixos/modules/services/cluster/rancher/k3s.nix
@@ -114,13 +114,11 @@ in
 
   # implementation
 
-  config = lib.mkIf cfg.enable (
-    lib.recursiveUpdate baseModule.config {
-      warnings = (
-        lib.optional (
-          cfg.disableAgent && cfg.images != [ ]
-        ) "k3s: Images are only imported on nodes with an enabled agent, they will be ignored by this node."
-      );
+  config = lib.mkIf cfg.enable (lib.mkMerge [
+    baseModule.config
+    {
+      warnings = lib.optional (cfg.disableAgent && cfg.images != [ ])
+        "k3s: Images are only imported on nodes with an enabled agent, they will be ignored by this node.";
 
       assertions = [
         {
@@ -133,5 +131,5 @@ in
         }
       ];
     }
-  );
+  ]);
 }
diff --git a/nixos/modules/services/cluster/rancher/rke2.nix b/nixos/modules/services/cluster/rancher/rke2.nix
index d1cd0b4630e7..056b6def2a9a 100644
--- a/nixos/modules/services/cluster/rancher/rke2.nix
+++ b/nixos/modules/services/cluster/rancher/rke2.nix
@@ -120,13 +120,11 @@ in
 
   # implementation
 
-  config = lib.mkIf cfg.enable (
-    lib.recursiveUpdate baseModule.config {
-      warnings = (
-        lib.optional (
-          cfg.role == "agent" && cfg.cni != null
-        ) "rke2: cni should not be set if role is 'agent'"
-      );
+  config = lib.mkIf cfg.enable (lib.mkMerge [
+    baseModule.config
+    {
+      warnings = lib.optional (cfg.role == "agent" && cfg.cni != null)
+        "rke2: cni should not be set if role is 'agent'";
 
       # Configure NetworkManager to ignore CNI network interfaces.
       # See: https://docs.rke2.io/known_issues#networkmanager
@@ -156,5 +154,5 @@ in
         groups.etcd = { };
       };
     }
-  );
+  ]);
 }
