From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] azure-cli: add ml extension
Date: Fri, 10 Jul 2026 15:05:20 +0000
Message-ID: <540390.patch.73b5a54662a2@nixpkgs.nixlore.dev>
In-Reply-To: <540390@nixpkgs.nixlore.dev>
References: <540390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540390/commits/73b5a54662a288a6b68b8278b734bb270f1dc449
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code Opus 4.8
---
 .../by-name/az/azure-cli/extensions-manual.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b19475fac5dd..26e7aa86385f 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -271,6 +271,24 @@
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
+  ml = mkAzExtension rec {
+    pname = "ml";
+    version = "2.44.0";
+    url = "https://github.com/Azure/azure-cli-extensions/releases/download/ml-${version}/ml-${version}-py3-none-any.whl";
+    hash = "sha256-Aqr208ZKEx4dKFSyS8W0pnU9tI2iJNodIYyE7Y03PMk=";
+    description = "Microsoft Azure Machine Learning Command-Line Tools";
+    propagatedBuildInputs = with python3Packages; [
+      azure-ai-ml
+      azure-identity
+      cryptography
+      docker
+    ];
+    # azure-mgmt-resourcegraph only backs a niche subcommand and is not packaged.
+    pythonRemoveDeps = [ "azure-mgmt-resourcegraph" ];
+    pythonRelaxDeps = true;
+    meta.maintainers = with lib.maintainers; [ jfroche ];
+  };
+
   rdbms-connect = mkAzExtension rec {
     pname = "rdbms-connect";
     version = "1.0.7";
