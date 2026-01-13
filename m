From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylode: 2.13.3 -> 3.2.1
Date: Tue, 13 Jan 2026 20:01:19 +0000
Message-ID: <479799.patch.5ab966e68bf2@nixpkgs.nixlore.dev>
In-Reply-To: <479799@nixpkgs.nixlore.dev>
References: <479799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479799/commits/5ab966e68bf2ad51ab5d3449c3d04feb9f21021e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RDFLib/pyLODE/releases/tag/3.2.1
---
 pkgs/by-name/py/pylode/package.nix | 33 +++++++++++++-----------------
 1 file changed, 14 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/py/pylode/package.nix b/pkgs/by-name/py/pylode/package.nix
index 7356f3b5b987..9fb7c9c8cdf5 100644
--- a/pkgs/by-name/py/pylode/package.nix
+++ b/pkgs/by-name/py/pylode/package.nix
@@ -4,47 +4,42 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pylode";
-  version = "2.13.3";
+  version = "3.2.1";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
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
