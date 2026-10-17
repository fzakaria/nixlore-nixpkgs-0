From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Package.heretic-llm: 1.4.0 -> 2.0.0
Date: Sat, 17 Oct 2026 20:34:05 +0000
Message-ID: <575385.patch.69eaa0dd5313@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/69eaa0dd531371169daf228d2942ce011974a710
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/heretic-llm/default.nix            | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/heretic-llm/default.nix b/pkgs/development/python-modules/heretic-llm/default.nix
index df322e60aca3..611186f34eb1 100644
--- a/pkgs/development/python-modules/heretic-llm/default.nix
+++ b/pkgs/development/python-modules/heretic-llm/default.nix
@@ -24,12 +24,13 @@
   rich,
   scikit-learn,
   tomli-w,
+  torchvision,
   transformers,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "heretic-llm";
-  version = "1.4.0";
+  version = "2.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -38,15 +39,16 @@ buildPythonPackage (finalAttrs: {
     owner = "p-e-w";
     repo = "heretic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jIWvHRsRo4wtos+2oNA8n0kz0GPLb03qEFsOQKTuMo8=";
+    hash = "sha256-rpnIElFd4IIS+6QW7toNyim692eMOcwB2gC1SmSHS9M=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.11,<0.9.0" "uv_build"
+    sed -ie 's/requires = \["uv_build[^"]*"]/requires = ["uv_build"]/' pyproject.toml
   '';
 
   pythonRelaxDeps = [
+    "accelerate"
+    "bitsandbytes"
     "datasets"
     "huggingface-hub"
     "peft"
@@ -75,6 +77,7 @@ buildPythonPackage (finalAttrs: {
     questionary
     rich
     tomli-w
+    torchvision
     transformers
   ];
 
