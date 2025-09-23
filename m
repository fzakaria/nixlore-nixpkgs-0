From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastnumbers: 5.1.0 -> 5.1.1
Date: Tue, 23 Sep 2025 07:44:46 +0000
Message-ID: <445440.patch.2dc7c7b71b8e@nixpkgs.nixlore.dev>
In-Reply-To: <445440@nixpkgs.nixlore.dev>
References: <445440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445440/commits/2dc7c7b71b8e32d150e80ff53b5c3599cf59baae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SethMMorton/fastnumbers/blob/5.1.1/CHANGELOG.md
---
 .../python-modules/fastnumbers/default.nix    | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fastnumbers/default.nix b/pkgs/development/python-modules/fastnumbers/default.nix
index 05fa830c1421..baf3dfd5c9d7 100644
--- a/pkgs/development/python-modules/fastnumbers/default.nix
+++ b/pkgs/development/python-modules/fastnumbers/default.nix
@@ -6,28 +6,26 @@
   hypothesis,
   numpy,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
-  typing-extensions,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "fastnumbers";
-  version = "5.1.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  version = "5.1.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SethMMorton";
     repo = "fastnumbers";
     tag = version;
-    hash = "sha256-TC9+xOvskABpChlrSJcHy6O7D7EnIKL6Ekt/vaLBX2E=";
+    hash = "sha256-7UjUkZPGsrtdQhgisI5IA37WvgGGiEXsey9NhATy064=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ typing-extensions ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   # Tests fail due to numeric precision differences on ARM
   # See https://github.com/SethMMorton/fastnumbers/issues/28
@@ -46,7 +44,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for number conversion";
     homepage = "https://github.com/SethMMorton/fastnumbers";
-    changelog = "https://github.com/SethMMorton/fastnumbers/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/SethMMorton/fastnumbers/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
