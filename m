From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.llm-anthropic: 0.25.1 -> 0.30
Date: Mon, 09 Nov 2026 00:44:34 +0000
Message-ID: <585203.patch.609095bef680@nixpkgs.nixlore.dev>
In-Reply-To: <585203@nixpkgs.nixlore.dev>
References: <585203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585203/commits/609095bef680b0e72de721c8fa20354af2ce03cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/llm-anthropic/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index 96a7508d0d0c..b432e9735af7 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -15,20 +15,25 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llm-anthropic";
-  version = "0.28";
+  version = "0.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-anthropic";
     tag = finalAttrs.version;
-    hash = "sha256-VfolA3CLil50Cad7DzLlr2LbpI8W4YJ502YoWeqbsW4=";
+    hash = "sha256-FEo56gX1khvXzJlAdBZqGp+ARReX/3CTj+KKIDumc5A=";
   };
 
   build-system = [
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "anthropic"
+    "llm"
+  ];
+
   dependencies = [
     anthropic
     llm
