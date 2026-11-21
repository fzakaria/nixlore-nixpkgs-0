From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] azure-cli-extensions.ml: init at 2.45.2
Date: Sat, 21 Nov 2026 22:14:50 +0000
Message-ID: <591502.patch.5be60eff4904@nixpkgs.nixlore.dev>
In-Reply-To: <591502@nixpkgs.nixlore.dev>
References: <591502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591502/commits/5be60eff4904e3e329334790501bd6e73573c18c
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../az/azure-cli/extensions-manual.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 879639500677..9fddc99d4ed0 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -275,6 +275,28 @@
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
+  ml = mkAzExtension rec {
+    pname = "ml";
+    version = "2.45.2";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/ml-${version}-py3-none-any.whl";
+    hash = "sha256-SeUKgY/kqIuLSwq7UixhsgFj2FyCOUPJodxtJAWN1wg=";
+    description = "Microsoft Azure Command-Line Tools AzureMachineLearningWorkspaces Extension";
+    propagatedBuildInputs = with python3Packages; [
+      azure-ai-ml
+      azure-identity
+      cryptography
+      docker
+    ];
+    # Upstream pins exact versions of both
+    pythonRelaxDeps = [
+      "azure-ai-ml"
+      "azure-identity"
+    ];
+    # Not in nixpkgs, and only needed to list virtual clusters
+    pythonRemoveDeps = [ "azure-mgmt-resourcegraph" ];
+    meta.maintainers = with lib.maintainers; [ takishima ];
+  };
+
   rdbms-connect = mkAzExtension rec {
     pname = "rdbms-connect";
     version = "1.0.7";
