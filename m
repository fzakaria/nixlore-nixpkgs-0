From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.azure-ai-vision-imageanalysis: switch to correct version, fix build
Date: Tue, 04 Aug 2026 09:36:34 +0000
Message-ID: <549079.patch.5969811ba16a@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/5969811ba16adeddacf4be4c1f5f367739939283
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-ai-vision-imageanalysis/default.nix             | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
index 6d01ee1c78e4..00156c47e701 100644
--- a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
+++ b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
@@ -10,14 +10,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-ai-vision-imageanalysis";
-  version = "39.0.0";
+  version = "1.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
-    tag = "azure-mgmt-containerservice_${finalAttrs.version}";
-    hash = "sha256-zufXc8LR4STHi/jjV0bcLsifcHIif2m+3Q/KZlsSkRw=";
+    tag = "azure-ai-vision-imageanalysis_${finalAttrs.version}";
+    hash = "sha256-gkOKD7koHmsApnylnlQ+/PkbhyUKwigeawznPlU1jvM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdk/vision/azure-ai-vision-imageanalysis";
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Azure Image Analysis client library for Python";
     homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/vision/azure-ai-vision-imageanalysis";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/${finalAttrs.src.tag}/sdk/vision/azure-ai-vision-imageanalysis/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
