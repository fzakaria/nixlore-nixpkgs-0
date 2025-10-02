From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.botorch: add optional-dependencies.pymoo
Date: Thu, 02 Oct 2025 18:10:04 +0000
Message-ID: <448044.patch.4ca551bbe89c@nixpkgs.nixlore.dev>
In-Reply-To: <448044@nixpkgs.nixlore.dev>
References: <448044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448044/commits/4ca551bbe89c6e06430f8ad49eb7dfe6c802d087
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/botorch/default.nix        | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 4253117e7563..f2b60e3b4a26 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -3,15 +3,24 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   gpytorch,
   linear-operator,
   multipledispatch,
   pyre-extensions,
   pyro-ppl,
-  setuptools,
-  setuptools-scm,
-  torch,
   scipy,
+  torch,
+
+  # optional-dependencies
+  pymoo,
+
+  # tests
   pytestCheckHook,
   pythonAtLeast,
 }:
@@ -43,6 +52,12 @@ buildPythonPackage rec {
     torch
   ];
 
+  optional-dependencies = {
+    pymoo = [
+      pymoo
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
