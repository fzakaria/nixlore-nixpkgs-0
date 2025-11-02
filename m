From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mkdocs-glightbox 0.4.0 -> 0.5.2
Date: Sun, 02 Nov 2025 17:42:00 +0000
Message-ID: <457858.patch.9fd2a267b7a1@nixpkgs.nixlore.dev>
In-Reply-To: <457858@nixpkgs.nixlore.dev>
References: <457858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457858/commits/9fd2a267b7a1f6e867e7894752f7d27be531f0e8
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-glightbox/default.nix              | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-glightbox/default.nix b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
index 65fdad8f38a8..5baa70cc59be 100644
--- a/pkgs/development/python-modules/mkdocs-glightbox/default.nix
+++ b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
@@ -2,31 +2,38 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
+  selectolax,
   pytestCheckHook,
   pytest-click,
+  pytest-timeout,
   mkdocs-material,
 }:
 
 buildPythonPackage rec {
   pname = "mkdocs-glightbox";
-  version = "0.4.0";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blueswen";
     repo = "mkdocs-glightbox";
     tag = "v${version}";
-    hash = "sha256-9HgXK7cE2z0fvKwEpCG5PTaaqGiet9KMNN2Ys9VJgeE=";
+    hash = "sha256-6HkBeZHBLR3HqWh3WjjCqxR85nQuQqq9+7UwbXOZHRk=";
   };
 
   build-system = [
-    setuptools
+    hatchling
+  ];
+
+  dependencies = [
+    selectolax
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-click
+    pytest-timeout
     mkdocs-material
   ];
 
@@ -35,6 +42,11 @@ buildPythonPackage rec {
     "privacy"
   ];
 
+  disabledTestPaths = [
+    # dont execute benchmarks on hydra
+    "tests/test_perf.py"
+  ];
+
   pythonImportsCheck = [
     "mkdocs_glightbox"
   ];
