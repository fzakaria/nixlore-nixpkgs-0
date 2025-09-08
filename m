From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kubernetes: bump featureGates used in test, to work with v1.34
Date: Mon, 08 Sep 2025 09:26:03 +0000
Message-ID: <441158.patch.4080cc6be865@nixpkgs.nixlore.dev>
In-Reply-To: <441158@nixpkgs.nixlore.dev>
References: <441158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441158/commits/4080cc6be865a9322598ccc4af5c69cfcd34f617
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index 6c6a5433f501..ff943ef17763 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -85,8 +85,8 @@ let
               # the future, see link below to find new ones
               # https://kubernetes.io/docs/reference/command-line-tools-reference/feature-gates/
               featureGates = {
-                AnonymousAuthConfigurableEndpoints = true;
-                ConsistentListFromCache = false;
+                AllowParsingUserUIDFromCertAuth = true;
+                ClusterTrustBundle = false;
               };
               masterAddress = "${masterName}.${config.networking.domain}";
             };
