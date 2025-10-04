From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gliner: 0.2.21 -> 0.2.22
Date: Sat, 04 Oct 2025 22:02:25 +0000
Message-ID: <448651.patch.9f70411c86f9@nixpkgs.nixlore.dev>
In-Reply-To: <448651@nixpkgs.nixlore.dev>
References: <448651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448651/commits/9f70411c86f97eecad7437a2d3cb3d61290ae016
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/urchade/GLiNER/compare/0.2.21...v0.2.22

Changelog: https://github.com/urchade/GLiNER/releases/tag/v0.2.22
---
 pkgs/development/python-modules/gliner/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gliner/default.nix b/pkgs/development/python-modules/gliner/default.nix
index b63b96443117..743aa3d357d5 100644
--- a/pkgs/development/python-modules/gliner/default.nix
+++ b/pkgs/development/python-modules/gliner/default.nix
@@ -17,20 +17,23 @@
 
 buildPythonPackage rec {
   pname = "gliner";
-  version = "0.2.21";
+  version = "0.2.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urchade";
     repo = "GLiNER";
-    tag = version;
-    hash = "sha256-v8Q/+et9yWeVSWt1K9Ahg3I4dz5/Ft+o1ueNOSaGEOU=";
+    tag = "v${version}";
+    hash = "sha256-UyqKn4cvrLUtSnfZoivgj7tw/mH/c8kmFwRQFrTIwhU=";
   };
 
   build-system = [
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "transformers"
+  ];
   dependencies = [
     huggingface-hub
     onnxruntime
