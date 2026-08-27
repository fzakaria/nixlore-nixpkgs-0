From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.36.3 -> 1.37.0
Date: Thu, 27 Aug 2026 09:51:34 +0000
Message-ID: <556989.patch.e4ac98eb17f5@nixpkgs.nixlore.dev>
In-Reply-To: <556989@nixpkgs.nixlore.dev>
References: <556989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556989/commits/e4ac98eb17f570cf6426828d91ee6e334823cd25
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the ClusterTrustBundle feature gate from NixOS integration
tests since it graduated to GA in 1.36 and was removed in 1.37.
Replaces it with ContextualLogging (Beta, default=true since 1.30)
to preserve both positive and negative feature gate test coverage.

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 nixos/tests/kubernetes/base.nix        | 2 +-
 pkgs/by-name/ku/kubernetes/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index 4665428a4027..f57f9d816554 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -84,7 +84,7 @@ let
               # https://kubernetes.io/docs/reference/command-line-tools-reference/feature-gates/
               featureGates = {
                 AllowParsingUserUIDFromCertAuth = true;
-                ClusterTrustBundle = false;
+                ContextualLogging = false;
               };
               masterAddress = "${masterName}.${config.networking.domain}";
             };
diff --git a/pkgs/by-name/ku/kubernetes/package.nix b/pkgs/by-name/ku/kubernetes/package.nix
index 4e9cd2b56578..da7d2037e2ee 100644
--- a/pkgs/by-name/ku/kubernetes/package.nix
+++ b/pkgs/by-name/ku/kubernetes/package.nix
@@ -23,13 +23,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes";
-  version = "1.36.3";
+  version = "1.37.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yqxE+it+uYQrJJs3TJI2D6IQRJizieUQyPQMLIOPWqA=";
+    hash = "sha256-irRDtPf+bk2uQ/QOcAXzYcrm/0pys/e4M5ITyL6omqs=";
   };
 
   vendorHash = null;
