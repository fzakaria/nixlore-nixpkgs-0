From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] azure-cli-extensions.arcappliance: init at 1.6.0
Date: Wed, 17 Sep 2025 16:20:51 +0000
Message-ID: <443796.patch.2573f3bf3458@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/2573f3bf34584b9aa480e81ed254f107a6a5bb44
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index fd442f974027..b6a875856537 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -77,6 +77,19 @@
     meta.maintainers = with lib.maintainers; [ andreasvoss ];
   };
 
+  arcappliance = mkAzExtension {
+    pname = "arcappliance";
+    version = "1.6.0";
+    url = "https://arcplatformcliextprod.z13.web.core.windows.net/arcappliance-1.6.0-py2.py3-none-any.whl";
+    hash = "sha256-1VTKp4R6ohI4C9QsZgAabJJMnkTycEQF7DDshw/7Qkw=";
+    description = "Microsoft Azure Command-Line Tools Arcappliance Extension";
+    propagatedBuildInputs = with python3Packages; [
+      jsonschema
+      kubernetes
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   azure-devops = mkAzExtension rec {
     pname = "azure-devops";
     version = "1.0.2";
