From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kubernetes-helmPlugins.helm-unittest: add update script
Date: Thu, 25 Sep 2025 16:03:28 +0000
Message-ID: <446075.patch.ae34eae5adcb@nixpkgs.nixlore.dev>
In-Reply-To: <446075@nixpkgs.nixlore.dev>
References: <446075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446075/commits/ae34eae5adcb01659031ab6a19a807e720e9973d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-unittest.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 6b3be9fd1b43..740e10f3cf51 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -29,6 +29,10 @@ buildGoModule rec {
     install -m644 -Dt $out/helm-unittest plugin.yaml
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "BDD styled unit test framework for Kubernetes Helm charts as a Helm plugin";
     homepage = "https://github.com/helm-unittest/helm-unittest";
