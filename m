From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kubernetes-helmPlugins.helm-unittest: modernize
Date: Thu, 25 Sep 2025 16:03:30 +0000
Message-ID: <446075.patch.209bf1d5c073@nixpkgs.nixlore.dev>
In-Reply-To: <446075@nixpkgs.nixlore.dev>
References: <446075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446075/commits/209bf1d5c07381f1cf0d789d7e5230160235b70b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/helm/plugins/helm-unittest.nix        | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index efb55fb512c1..bbab03e78ab4 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -6,14 +6,17 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
-  pname = "helm-unittest";
+let
   version = "1.0.1";
+in
+buildGoModule {
+  pname = "helm-unittest";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "helm-unittest";
     repo = "helm-unittest";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-bdLxW6dkA+jdn6UVOGngP3U0Do1zZt3Tnb9d6yVOGG0=";
   };
 
@@ -39,10 +42,10 @@ buildGoModule rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "BDD styled unit test framework for Kubernetes Helm charts as a Helm plugin";
     homepage = "https://github.com/helm-unittest/helm-unittest";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yurrriq ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yurrriq ];
   };
 }
