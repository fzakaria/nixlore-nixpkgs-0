From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.sphinx-autodoc-typehints: 3.13.2 -> 3.17.5
Date: Tue, 17 Nov 2026 09:43:39 +0000
Message-ID: <589427.patch.5f8c8b981eab@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/5f8c8b981eab00430ddacd1b00a90ff07826dd06
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/3.17.5
---
 .../sphinx-autodoc-typehints/default.nix             | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
index 850be46b09f2..cbb58c6c04a8 100644
--- a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -2,30 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-fancy-pypi-readme,
   hatch-vcs,
   hatchling,
   sphinx,
+  typing-extensions,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-autodoc-typehints";
-  version = "3.13.2";
+  version = "3.17.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "sphinx-autodoc-typehints";
     tag = finalAttrs.version;
-    hash = "sha256-UNTHt93FaQwFfROk0QEf9v30U8uHoC53oQu5iFVhINA=";
+    hash = "sha256-ZAac53Fre3ryGaCnk9EEFnN3/azKPNXsh01QCWS2UFM=";
   };
 
   build-system = [
+    hatch-fancy-pypi-readme
     hatch-vcs
     hatchling
   ];
 
-  dependencies = [ sphinx ];
+  dependencies = [
+    sphinx
+    typing-extensions
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
