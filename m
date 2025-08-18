From: "samuel" <wiwiwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelet: data-dir should set to /var/lib/kubelet, so that plugins can register properly
Date: Mon, 18 Aug 2025 05:09:17 +0000
Message-ID: <434637.patch.1d09f65aa018@nixpkgs.nixlore.dev>
In-Reply-To: <434637@nixpkgs.nixlore.dev>
References: <434637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434637/commits/1d09f65aa018c432cf472875d94dce17c0680836
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 9ab5d0baf8c7..36b21a84f3a6 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -377,7 +377,7 @@ in
                         --pod-infra-container-image=pause \
                         ${optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
                         ${optionalString (taints != "") "--register-with-taints=${taints}"} \
-                        --root-dir=${top.dataDir} \
+                        --root-dir=/var/lib/kubelet \
                         ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
                         ${cfg.extraOpts}
           '';
