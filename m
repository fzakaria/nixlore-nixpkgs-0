From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions: use correct changelog link
Date: Wed, 29 Apr 2026 16:17:46 +0000
Message-ID: <514779.patch.0c216eca9691@nixpkgs.nixlore.dev>
In-Reply-To: <514779@nixpkgs.nixlore.dev>
References: <514779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514779/commits/0c216eca9691dd99c11d520823ee406f5c1af55d
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-cli/extensions-manual.nix        |  9 ++++-
 pkgs/by-name/az/azure-cli/package.nix         | 38 ++++++++++++++++++-
 2 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 343cd12664af..afe3d4efe207 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -33,6 +33,7 @@
     url = "https://hybridaksstorage.z13.web.core.windows.net/HybridAKS/CLI/aksarc-1.5.62-py3-none-any.whl";
     hash = "sha256-PCy4SUbB4Vlj+fIwhufGwMJrrRehQr/W+QxAphTPnEk=";
     description = "Microsoft Azure Command-Line Tools HybridContainerService Extension";
+    changelog = null;
     propagatedBuildInputs = with python3Packages; [
       kubernetes
       paramiko
@@ -46,6 +47,7 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/alias-${version}-py2.py3-none-any.whl";
     hash = "sha256-BfgtdQJueA0nvTShvlf07A9CVQDYq07n6S/uB7lE2jM=";
     description = "Support for command aliases";
+    changelog = null;
     propagatedBuildInputs = with python3Packages; [
       jinja2
     ];
@@ -78,12 +80,13 @@
     meta.maintainers = with lib.maintainers; [ andreasvoss ];
   };
 
-  arcappliance = mkAzExtension {
+  arcappliance = mkAzExtension rec {
     pname = "arcappliance";
     version = "1.6.0";
     url = "https://arcplatformcliextprod.z13.web.core.windows.net/arcappliance-1.6.0-py2.py3-none-any.whl";
     hash = "sha256-1VTKp4R6ohI4C9QsZgAabJJMnkTycEQF7DDshw/7Qkw=";
     description = "Microsoft Azure Command-Line Tools Arcappliance Extension";
+    changelog = "https://github.com/Azure/azure-cli-extensions/releases/tag/arcappliance-${version}";
     propagatedBuildInputs = with python3Packages; [
       jsonschema
       kubernetes
@@ -97,6 +100,7 @@
     url = "https://azurearcdatacli.z13.web.core.windows.net/arcdata-1.5.25-py2.py3-none-any.whl";
     hash = "sha256-/ejgjd/O37GtS6/+gzsscImoLllaDYCl2LS8m+pulTw=";
     description = "Tools for managing ArcData";
+    changelog = "https://learn.microsoft.com/en-us/azure/azure-arc/data/release-notes";
     propagatedBuildInputs = with python3Packages; [
       jinja2
       jsonpatch
@@ -129,6 +133,7 @@
     url = "https://github.com/Azure/azure-cli-extensions/releases/download/azure-devops-${version}/azure_devops-${version}-py2.py3-none-any.whl";
     hash = "sha256-4rDeAqOnRRKMP26MJxG4u9vBuos6/SQIoVgfNbBpulk=";
     description = "Tools for managing Azure DevOps";
+    changelog = "https://github.com/Azure/azure-devops-cli-extension/releases/tag/20250624.2";
     propagatedBuildInputs = with python3Packages; [ distro ];
     meta.maintainers = with lib.maintainers; [ katexochen ];
   };
@@ -139,6 +144,7 @@
     version = "0.25.0";
     url = "https://github.com/Azure/azure-iot-cli-extension/releases/download/v${version}/azure_iot-${version}-py3-none-any.whl";
     hash = "sha256-fbS8B2Z++oRyUT2eEh+yVR/K6uaCVce8B2itQXfBscY=";
+    changelog = "https://github.com/Azure/azure-iot-cli-extension/blob/main/HISTORY.rst";
     propagatedBuildInputs = (
       with python3Packages;
       [
@@ -166,6 +172,7 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/cloud_service-1.0.1-py3-none-any.whl";
     hash = "sha256-9rLYCn6rO6vTGFdBtGfgHQwceKbtf/t48DG4dQBzc+Q=";
     description = "Microsoft Azure Command-Line Tools ComputeManagementClient Extension";
+    changelog = "https://github.com/Azure/azure-cli-extensions/blob/main/src/cloudservice/HISTORY.rst";
     propagatedBuildInputs = with python3Packages; [
       azure-mgmt-compute
     ];
diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 8ced980fbff2..0519998c5364 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -48,6 +48,7 @@ let
       url,
       hash,
       description,
+      changelog ? "https://github.com/Azure/azure-cli-extensions/blob/main/src/${pname}/HISTORY.rst",
       ...
     }@args:
     let
@@ -64,16 +65,17 @@ let
             inherit description;
             inherit (azure-cli.meta) platforms maintainers;
             homepage = "https://github.com/Azure/azure-cli-extensions";
-            changelog = "https://github.com/Azure/azure-cli-extensions/blob/main/src/${pname}/HISTORY.rst";
             license = lib.licenses.mit;
             sourceProvenance = [ lib.sourceTypes.fromSource ];
           }
+          // lib.optionalAttrs (changelog != null) { inherit changelog; }
           // args.meta or { };
         }
         // (removeAttrs args [
           "url"
           "hash"
           "description"
+          "changelog"
           "passthru"
           "meta"
         ])
@@ -112,7 +114,39 @@ let
     '';
 
   extensions-generated = lib.mapAttrs (
-    name: ext: mkAzExtension (ext // { passthru.updateScript = [ ]; })
+    name: ext:
+    let
+      changelog =
+        if name == "cli-translator" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/cli-translator/HISTORY.md"
+        else if name == "cloud-service" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/cloudservice/HISTORY.rst"
+        else if name == "customlocation" then
+          "https://github.com/Azure/azure-cli-extensions/releases/tag/customlocation-${ext.version}"
+        else if name == "deploy-to-azure" then
+          "https://github.com/Azure/deploy-to-azure-cli-extension/releases/tag/20200318.1"
+        else if name == "fzf" then
+          "https://github.com/phealy/azure-cli-fzf/releases/tag/${ext.version}"
+        else if name == "image-copy-extension" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/image-copy/HISTORY.rst"
+        else if name == "sentinel" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/securityinsight/HISTORY.rst"
+        else if name == "stack-hci-vm" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/stack-hci/HISTORY.rst"
+        else if name == "support" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/support/HISTORY.md"
+        else if name == "virtual-network-manager" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/network-manager/HISTORY.rst"
+        else if name == "vmware" then
+          "https://github.com/Azure/azure-cli-extensions/blob/main/src/vmware/HISTORY.md"
+        else
+          null;
+    in
+    mkAzExtension (
+      ext
+      // { passthru.updateScript = [ ]; }
+      // lib.optionalAttrs (changelog != null) { inherit changelog; }
+    )
   ) (builtins.fromJSON (builtins.readFile ./extensions-generated.json));
   extensions-manual = callPackages ./extensions-manual.nix {
     inherit mkAzExtension;
