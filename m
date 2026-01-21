From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy-loggers: cleanup, fix on python>=3.14
Date: Wed, 21 Jan 2026 00:06:38 +0000
Message-ID: <482129.patch.1deb6118f231@nixpkgs.nixlore.dev>
In-Reply-To: <482129@nixpkgs.nixlore.dev>
References: <482129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482129/commits/1deb6118f231e1c0f532986c3ea291daa5724014
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy-loggers/default.nix  | 43 +++++++++++++++----
 1 file changed, 35 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
index b111a608cbcd..6d26d06df22f 100644
--- a/pkgs/development/python-modules/spacy-loggers/default.nix
+++ b/pkgs/development/python-modules/spacy-loggers/default.nix
@@ -1,35 +1,62 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   wandb,
   wasabi,
+
+  # tests
+  pytestCheckHook,
+  spacy,
+  spacy-loggers,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "spacy-loggers";
   version = "1.0.5";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-1gsL2/kVpg5RbMLmU7rv+Ubwz8RhtFLRGk1UWMb+XyQ=";
+  src = fetchFromGitHub {
+    owner = "explosion";
+    repo = "spacy-loggers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kl8FSs+sbIF2Ml5AJhP5aY7lWnDLqUr7QBAq+63SW5Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     wandb
     wasabi
   ];
 
   pythonImportsCheck = [ "spacy_loggers" ];
 
+  nativeCheckInputs = [
+    spacy
+    pytestCheckHook
+  ];
   # skipping the checks, because it requires a cycle dependency to spacy as well.
   doCheck = false;
 
+  passthru = {
+    tests.pytest = spacy-loggers.overridePythonAttrs {
+      doCheck = true;
+    };
+  };
+
   meta = {
     description = "Logging utilities for spaCy";
     homepage = "https://github.com/explosion/spacy-loggers";
+    changelog = "https://github.com/explosion/spacy-loggers/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stunkymonkey ];
   };
-}
+})
