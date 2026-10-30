From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.paragraphs: 1.0.1 -> 1.1.0
Date: Fri, 30 Oct 2026 00:05:13 +0000
Message-ID: <580736.patch.ee786ce709cd@nixpkgs.nixlore.dev>
In-Reply-To: <580736@nixpkgs.nixlore.dev>
References: <580736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580736/commits/ee786ce709cd6790c43beadbe8e61b69ee390806
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ShayHill/paragraphs/releases/tag/1.1.0
---
 .../python-modules/paragraphs/default.nix     | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/paragraphs/default.nix b/pkgs/development/python-modules/paragraphs/default.nix
index 86b74d701152..b21a522e1da4 100644
--- a/pkgs/development/python-modules/paragraphs/default.nix
+++ b/pkgs/development/python-modules/paragraphs/default.nix
@@ -3,36 +3,36 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  setuptools-scm,
-  setuptools,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "paragraphs";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ShayHill";
     repo = "paragraphs";
     tag = version;
-    hash = "sha256-u5/oNOCLdvfQVEIEpraeNLjTUoh3eJQ6qSExnkzTmNw=";
+    hash = "sha256-iRrHTqM7goJ1Ep1dbVo9PwDe0mXpnrj80UV6UDnws14=";
   };
 
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.25,<0.12.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [
-    "paragraphs"
-  ];
+  pythonImportsCheck = [ "paragraphs" ];
 
   meta = {
     description = "Module to incorporate long strings";
     homepage = "https://github.com/ShayHill/paragraphs";
+    changelog = "https://github.com/ShayHill/paragraphs/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
