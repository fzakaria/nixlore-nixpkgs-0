From: "Patrick Collins" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update flannel rbac
Date: Sun, 11 Jan 2026 21:45:12 +0000
Message-ID: <479159.patch.bfd136593ba1@nixpkgs.nixlore.dev>
In-Reply-To: <479159@nixpkgs.nixlore.dev>
References: <479159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479159/commits/bfd136593ba152868082f1b4e9adcd58f6540045
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add missing permission; present in flannel docs.
confirmed required in practice; getting errors without this.
---
 nixos/modules/services/cluster/kubernetes/flannel.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index cc1cc0b9574a..c07ef088d93d 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -77,6 +77,7 @@ in
             kind = "ClusterRole";
             metadata = {
               name = "flannel";
+              labels.k8s-app = "flannel";
             };
             rules = [
               {
@@ -88,6 +89,7 @@ in
                 apiGroups = [ "" ];
                 resources = [ "nodes" ];
                 verbs = [
+                  "get"
                   "list"
                   "watch"
                 ];
