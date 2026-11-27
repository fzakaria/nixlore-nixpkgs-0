From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heretic-llm: support image processor class models
Date: Fri, 27 Nov 2026 18:00:46 +0000
Message-ID: <594282.patch.59535839cee6@nixpkgs.nixlore.dev>
In-Reply-To: <594282@nixpkgs.nixlore.dev>
References: <594282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594282/commits/59535839cee6540c5fc07fd7144f78a2619f5062
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ValueError: Could not load any image processor class for intel/llava-gemma-2b. The model configuration resolves to the following image processor
classes: pil: CLIPImageProcessorPil, torchvision: CLIPImageProcessor. None of these classes could be imported. Missing optional dependencies:
torchvision, Pillow. Please install the missing dependencies or select a backend that is available in your environment.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/heretic-llm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/heretic-llm/default.nix b/pkgs/development/python-modules/heretic-llm/default.nix
index 16c16c8c6290..0ed5a7031049 100644
--- a/pkgs/development/python-modules/heretic-llm/default.nix
+++ b/pkgs/development/python-modules/heretic-llm/default.nix
@@ -16,6 +16,7 @@
   numpy,
   optuna,
   peft,
+  pillow,
   psutil,
   py-cpuinfo,
   pydantic-settings,
@@ -71,6 +72,7 @@ buildPythonPackage (finalAttrs: {
     lm-eval
     optuna
     peft
+    pillow
     psutil
     py-cpuinfo
     pydantic-settings
