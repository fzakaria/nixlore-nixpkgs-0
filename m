From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] azure-cli-extensions.cloud-service: init at 1.0.1
Date: Wed, 17 Sep 2025 16:20:54 +0000
Message-ID: <443796.patch.d7e8752fd9cd@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/d7e8752fd9cda2e21266f576ed804ee21fa6274f
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index bcf29ba3dd1e..d3c8681219f1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -159,6 +159,18 @@
     meta.maintainers = with lib.maintainers; [ mikut ];
   };
 
+  cloud-service = mkAzExtension {
+    pname = "cloud-service";
+    version = "1.0.1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/cloud_service-1.0.1-py3-none-any.whl";
+    hash = "sha256-9rLYCn6rO6vTGFdBtGfgHQwceKbtf/t48DG4dQBzc+Q=";
+    description = "Microsoft Azure Command-Line Tools ComputeManagementClient Extension";
+    propagatedBuildInputs = with python3Packages; [
+      azure-mgmt-compute
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   confcom = mkAzExtension rec {
     pname = "confcom";
     version = "1.2.6";
