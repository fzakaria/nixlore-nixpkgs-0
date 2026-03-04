From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/89] python3Packages.llama-cloud-services: migrate to finalAttrs
Date: Wed, 04 Mar 2026 22:29:22 +0000
Message-ID: <496714.patch.a8acb510eff4@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/a8acb510eff484313f0889f9b22b37a936bedbd2
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-cloud-services/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud-services/default.nix b/pkgs/development/python-modules/llama-cloud-services/default.nix
index 95aba689c682..016731daf7f1 100644
--- a/pkgs/development/python-modules/llama-cloud-services/default.nix
+++ b/pkgs/development/python-modules/llama-cloud-services/default.nix
@@ -13,7 +13,7 @@
   python-dotenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "llama-cloud-services";
   version = "0.6.94";
   pyproject = true;
@@ -21,11 +21,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_cloud_services";
-    tag = "llama-cloud-services-py%40${version}";
+    tag = "llama-cloud-services-py%40${finalAttrs.version}";
     hash = "sha256-BjwXdv7ekehYGGnKk0ElVlxmGkmtam9RLECgxfM7lYc=";
   };
 
-  sourceRoot = "${src.name}/py";
+  sourceRoot = "${finalAttrs.src.name}/py";
 
   pythonRelaxDeps = [ "llama-cloud" ];
 
@@ -57,8 +57,8 @@ buildPythonPackage rec {
   meta = {
     description = "Knowledge Agents and Management in the Cloud";
     homepage = "https://github.com/run-llama/llama_cloud_services";
-    changelog = "https://github.com/run-llama/llama_cloud_services/releases/tag/${src.tag}";
+    changelog = "https://github.com/run-llama/llama_cloud_services/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
