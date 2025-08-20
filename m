From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.add-trailing-comma: refactor
Date: Wed, 20 Aug 2025 20:41:08 +0000
Message-ID: <435387.patch.e666f63738b5@nixpkgs.nixlore.dev>
In-Reply-To: <435387@nixpkgs.nixlore.dev>
References: <435387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435387/commits/e666f63738b5bae26206c7c58ee5020280303a96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-trailing-comma/default.nix               | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/add-trailing-comma/default.nix b/pkgs/development/python-modules/add-trailing-comma/default.nix
index ef046cd26cbf..9b0875773dfb 100644
--- a/pkgs/development/python-modules/add-trailing-comma/default.nix
+++ b/pkgs/development/python-modules/add-trailing-comma/default.nix
@@ -4,34 +4,38 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   tokenize-rt,
 }:
 
 buildPythonPackage rec {
   pname = "add-trailing-comma";
   version = "3.2.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "add-trailing-comma";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-b9EHlx149NUAo9UHDZLE3BwSJY5WpxsUYi1mqz7rnHA=";
   };
 
-  propagatedBuildInputs = [ tokenize-rt ];
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [ "add_trailing_comma" ];
+  dependencies = [ tokenize-rt ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "add_trailing_comma" ];
+
   meta = with lib; {
     description = "Tool (and pre-commit hook) to automatically add trailing commas to calls and literals";
-    mainProgram = "add-trailing-comma";
     homepage = "https://github.com/asottile/add-trailing-comma";
+    changelog = "https://github.com/asottile/add-trailing-comma/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ gador ];
+    mainProgram = "add-trailing-comma";
   };
 }
