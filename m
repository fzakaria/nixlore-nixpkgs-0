From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.translation-finder: 3.1 -> 3.4.0
Date: Fri, 10 Jul 2026 13:54:33 +0000
Message-ID: <540351.patch.88b6821f17ce@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/88b6821f17ce7ecdbfe1ecac963b231689e36c7e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/translation-finder/compare/3.1...3.4.0

Changelog: https://github.com/WeblateOrg/translation-finder/blob/3.4.0/CHANGES.rst
---
 .../python-modules/translation-finder/default.nix     | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
index 79ee3e701f85..614a1e796649 100644
--- a/pkgs/development/python-modules/translation-finder/default.nix
+++ b/pkgs/development/python-modules/translation-finder/default.nix
@@ -7,13 +7,15 @@
   ruamel-yaml,
   weblate-language-data,
   pytestCheckHook,
+  hypothesis,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "translation-finder";
-  version = "3.1";
+  version = "3.4.0";
 
   pyproject = true;
+  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Only weblate uses this and we want to follow its version constraints
@@ -21,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "translation-finder";
     tag = finalAttrs.version;
-    hash = "sha256-sRqn7K39R4A83USCng5wu14eKq4VqUp9tPzg8Qb8MOU=";
+    hash = "sha256-uPX3jKQoQxvtu01TwSmmFOjxMtiZsAwBja9jilaa5+o=";
   };
 
   build-system = [ setuptools ];
@@ -32,7 +34,10 @@ buildPythonPackage (finalAttrs: {
     weblate-language-data
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
 
   pythonImportsCheck = [ "translation_finder" ];
 
