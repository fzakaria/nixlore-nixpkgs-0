From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysmt: modernize
Date: Sun, 22 Nov 2026 22:33:21 +0000
Message-ID: <591888.patch.023409a4e803@nixpkgs.nixlore.dev>
In-Reply-To: <591888@nixpkgs.nixlore.dev>
References: <591888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591888/commits/023409a4e8034feb9bac2f2d8958a112206cb162
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmt/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
index 9c8dc2ede326..251ccccef4ab 100644
--- a/pkgs/development/python-modules/pysmt/default.nix
+++ b/pkgs/development/python-modules/pysmt/default.nix
@@ -3,29 +3,33 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysmt";
   version = "0.10.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysmt";
     repo = "pysmt";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MCw2a3KLROBwc0NHBz0Qf6YAsVfDt8pqyVL3G2ZkbZg=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pysmt" ];
 
   meta = {
     description = "Python library for SMT formulae manipulation and solving";
-    mainProgram = "pysmt-install";
     homepage = "https://github.com/pysmt/pysmt";
+    changelog = "https://github.com/pysmt/pysmt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pysmt-install";
   };
-}
+})
