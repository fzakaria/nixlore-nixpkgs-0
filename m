From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/39] python3Packages.comfyui-workflow-templates: properly provide deps
Date: Wed, 10 Sep 2025 17:58:34 +0000
Message-ID: <441841.patch.7d206e9d4ec6@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/7d206e9d4ec6c0cd2f5900af4dec2bf494a6cbdf
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfyui-workflow-templates/default.nix   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index a537163c5819..955439811165 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -57,7 +57,11 @@ buildPythonPackage rec {
     hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
   };
 
-  build-system = [ setuptools ] ++ lib.attrValues subPackages;
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = lib.attrValues subPackages;
 
   pythonImportsCheck = [ "comfyui_workflow_templates" ];
 
