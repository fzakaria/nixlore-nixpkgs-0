From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heretic-llm: 1.2.0 -> 1.4.0
Date: Thu, 09 Jul 2026 22:42:21 +0000
Message-ID: <540135.patch.6100a7c743fc@nixpkgs.nixlore.dev>
In-Reply-To: <540135@nixpkgs.nixlore.dev>
References: <540135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540135/commits/6100a7c743fc30c31a931aeae857bae4f8421588
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/p-e-w/heretic/compare/v1.2.0...v1.4.0

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/heretic-llm/default.nix    | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/heretic-llm/default.nix b/pkgs/development/python-modules/heretic-llm/default.nix
index fb7a05c08439..df322e60aca3 100644
--- a/pkgs/development/python-modules/heretic-llm/default.nix
+++ b/pkgs/development/python-modules/heretic-llm/default.nix
@@ -1,39 +1,44 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
   accelerate,
   bitsandbytes,
-  buildPythonPackage,
   datasets,
-  fetchFromGitHub,
-  # geom-median,
   hf-transfer,
   huggingface-hub,
   imageio,
+  immutabledict,
   kernels,
+  langdetect,
+  lm-eval,
   matplotlib,
   numpy,
   optuna,
-  # pacmap,
   peft,
   psutil,
+  py-cpuinfo,
   pydantic-settings,
   questionary,
   rich,
   scikit-learn,
+  tomli-w,
   transformers,
-  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "heretic-llm";
-  version = "1.2.0";
+  version = "1.4.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "heretic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KmqbOAOII1SP7wpdvGxtzQJt5NmlnF/o99NuZ21vO0s=";
+    hash = "sha256-jIWvHRsRo4wtos+2oNA8n0kz0GPLb03qEFsOQKTuMo8=";
   };
 
   postPatch = ''
@@ -42,7 +47,11 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
+    "datasets"
     "huggingface-hub"
+    "peft"
+    "pydantic-settings"
+    "rich"
     "transformers"
   ];
 
@@ -54,13 +63,18 @@ buildPythonPackage (finalAttrs: {
     datasets
     hf-transfer
     huggingface-hub
+    immutabledict
     kernels
+    langdetect
+    lm-eval
     optuna
     peft
     psutil
+    py-cpuinfo
     pydantic-settings
     questionary
     rich
+    tomli-w
     transformers
   ];
 
