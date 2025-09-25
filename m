From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kubernetes-helmPlugins.helm-unittest: 0.7.2 -> 1.0.1
Date: Thu, 25 Sep 2025 16:03:29 +0000
Message-ID: <446075.patch.cbded030b8ab@nixpkgs.nixlore.dev>
In-Reply-To: <446075@nixpkgs.nixlore.dev>
References: <446075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446075/commits/cbded030b8ab103ac24ac09919bed2d281fdbce3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/helm/plugins/helm-unittest.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index 740e10f3cf51..efb55fb512c1 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -2,20 +2,22 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  yq-go,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "helm-unittest";
-  version = "0.7.2";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "helm-unittest";
     repo = "helm-unittest";
     rev = "v${version}";
-    hash = "sha256-RWucFZlyVYV5pHFGP7x5I+SILAJ9k12R7l5o7WKGS/c=";
+    hash = "sha256-bdLxW6dkA+jdn6UVOGngP3U0Do1zZt3Tnb9d6yVOGG0=";
   };
 
-  vendorHash = "sha256-tTM9n/ahtAJoQt0fwf1jrSokWER+cOnpPX7NTNrhKc4=";
+  vendorHash = "sha256-kiQRttnXgcTAElPlggkk11BGilcA+hG8doMq5eAmH6Q=";
 
   # NOTE: Remove the install and upgrade hooks.
   postPatch = ''
@@ -29,6 +31,10 @@ buildGoModule rec {
     install -m644 -Dt $out/helm-unittest plugin.yaml
   '';
 
+  nativeCheckInputs = [
+    yq-go
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
