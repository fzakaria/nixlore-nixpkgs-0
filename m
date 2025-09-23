From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huggingface-hub: 0.34.4 -> 0.35.0, add osbm to maintainers
Date: Tue, 23 Sep 2025 10:33:19 +0000
Message-ID: <445500.patch.95ddc3dfd4ae@nixpkgs.nixlore.dev>
In-Reply-To: <445500@nixpkgs.nixlore.dev>
References: <445500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445500/commits/95ddc3dfd4ae30a9d95d6d830122a6a90bf90fd7
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/huggingface-hub/default.nix        | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index d0777a4170c2..0a2a992da1f2 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage rec {
   pname = "huggingface-hub";
-  version = "0.34.4";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${version}";
-    hash = "sha256-2R4G/2VBj/URVdVn/1dPBDdFCdXZymPc2zdbzddyYwU=";
+    hash = "sha256-b7zuqY1d2wBjqyQ3nxhXg33limR1Nq3dGS2YoY5xcsQ=";
   };
 
   build-system = [ setuptools ];
@@ -107,10 +107,13 @@ buildPythonPackage rec {
 
   meta = {
     description = "Download and publish models and other files on the huggingface.co hub";
-    mainProgram = "huggingface-cli";
+    mainProgram = "hf";
     homepage = "https://github.com/huggingface/huggingface_hub";
     changelog = "https://github.com/huggingface/huggingface_hub/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      osbm
+    ];
   };
 }
