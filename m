From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] pylode: 2.13.3 -> 3.2.1
Date: Tue, 13 Jan 2026 13:29:43 +0000
Message-ID: <479685.patch.4e3053279f9e@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/4e3053279f9e2ca67fb68e695b664a182001daf9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RDFLib/pyLODE/releases/tag/3.2.1
---
 pkgs/by-name/py/pylode/package.nix | 31 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/py/pylode/package.nix b/pkgs/by-name/py/pylode/package.nix
index 099007f6a661..9fb7c9c8cdf5 100644
--- a/pkgs/by-name/py/pylode/package.nix
+++ b/pkgs/by-name/py/pylode/package.nix
@@ -4,45 +4,42 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pylode";
-  version = "2.13.3";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RDFLib";
     repo = "pylode";
-    tag = version;
-    sha256 = "sha256-AtqkxnpEL+580S/iKCaRcsQO6LLYhkJxyNx6fi3atbE=";
+    tag = finalAttrs.version;
+    hash = "sha256-X12rcXvFvMB5tZ3WtfCE+yb8mhed9FnscjiTmMcSyV4=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  pythonRelaxDeps = [ "rdflib" ];
+
+  build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
     beautifulsoup4
-    falcon
-    jinja2
+    dominate
+    html5lib
+    httpx
     markdown
-    python-dateutil
     rdflib
-    requests
   ];
 
-  pythonRelaxDeps = [ "rdflib" ];
-
   # Path issues with the tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "pylode"
-  ];
+  pythonImportsCheck = [ "pylode" ];
 
   meta = {
     description = "OWL ontology documentation tool using Python and templating, based on LODE";
     homepage = "https://github.com/RDFLib/pyLODE";
-    # Next release will move to BSD3
-    license = lib.licenses.gpl3Only;
+    changelog = "https://github.com/RDFLib/pyLODE/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ koslambrou ];
     mainProgram = "pylode";
   };
-}
+})
