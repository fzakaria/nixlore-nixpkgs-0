From: "pixel" <edwardoliverthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: don't include usernames in certificate SANs
Date: Sat, 14 Nov 2026 19:52:26 +0000
Message-ID: <588320.patch.987663372e2d@nixpkgs.nixlore.dev>
In-Reply-To: <588320@nixpkgs.nixlore.dev>
References: <588320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588320/commits/987663372e2dd67261a675cb4817334072cddf82
X-GitHub-Login: pixel-87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Client certs used a k8s username as a CN, e.g. 'system:kube-scheduler'.
These usernames were being added to the requested SAN list. cfssl parsed this as a URI due to the ...: prefix, so when certmgr compares request to the cert, request contains the correct username, whereas the actual cert contains that username parsed as a URI. This mismatch causes the cert ot be reissued, restarting the control plane.

This commit only adds the CN to the SAN list when it can be a hostname. The actual CN is unchanged, so this only affects teh certificate, not the K8s username or RBAC
---
 nixos/modules/services/cluster/kubernetes/pki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index e4f8cf44e703..eb1398baa7ed 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -251,7 +251,7 @@ in
               };
               private_key = cert.privateKeyOptions;
               request = {
-                hosts = [ cert.CN ] ++ cert.hosts;
+                hosts = optional (!hasInfix ":" cert.CN) cert.CN ++ cert.hosts;
                 inherit (cert) CN;
                 key = {
                   algo = "rsa";
