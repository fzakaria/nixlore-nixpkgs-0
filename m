From: "Patrick Collins" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add matching flannel rbac label to crb
Date: Sun, 11 Jan 2026 21:45:13 +0000
Message-ID: <479159.patch.478358ec54a1@nixpkgs.nixlore.dev>
In-Reply-To: <479159@nixpkgs.nixlore.dev>
References: <479159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479159/commits/478358ec54a1a6b81b57193717c2e7fd0da355c4
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/flannel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index c07ef088d93d..d3653bddf2c9 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -107,6 +107,7 @@ in
             kind = "ClusterRoleBinding";
             metadata = {
               name = "flannel";
+              labels.k8s-app = "flannel";
             };
             roleRef = {
               apiGroup = "rbac.authorization.k8s.io";
