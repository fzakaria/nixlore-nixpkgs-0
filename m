From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gto: cleanup & fix build
Date: Mon, 19 Oct 2026 19:34:32 +0000
Message-ID: <576084.patch.6347284971ec@nixpkgs.nixlore.dev>
In-Reply-To: <576084@nixpkgs.nixlore.dev>
References: <576084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576084/commits/6347284971ec89abac356aa265f5a5c3ee2a652c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gto/default.nix            | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index af5b9e92dbba..878b6529c79c 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -1,26 +1,33 @@
 {
   lib,
   buildPythonPackage,
-  cacert,
-  entrypoints,
   fetchFromGitHub,
-  freezegun,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  click,
+  entrypoints,
   funcy,
-  gitSetupHook,
   pydantic,
   pydantic-settings,
-  pytest-cov-stub,
-  pytest-mock,
-  pytest-test-utils,
-  pytestCheckHook,
   rich,
   ruamel-yaml,
   scmrepo,
   semver,
-  setuptools-scm,
-  setuptools,
   tabulate,
   typer,
+
+  # tests
+  cacert,
+  freezegun,
+  gitSetupHook,
+  pytest-cov-stub,
+  pytest-mock,
+  pytest-test-utils,
+  pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -42,6 +49,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    click
     entrypoints
     funcy
     pydantic
