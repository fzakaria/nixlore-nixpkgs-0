From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.confection: 0.1.5 -> 1.2.2
Date: Sun, 22 Mar 2026 16:28:12 +0000
Message-ID: <502242.patch.918aacb6a49e@nixpkgs.nixlore.dev>
In-Reply-To: <502242@nixpkgs.nixlore.dev>
References: <502242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502242/commits/918aacb6a49e7561b0ddf1cc741a0d967f75450c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/explosion/confection/releases/tag/v1.2.2
---
 .../python-modules/confection/default.nix     | 50 ++++++++++++++-----
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/confection/default.nix b/pkgs/development/python-modules/confection/default.nix
index c3950d749d17..14dc49f4b260 100644
--- a/pkgs/development/python-modules/confection/default.nix
+++ b/pkgs/development/python-modules/confection/default.nix
@@ -2,37 +2,61 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  catalogue,
+  hypothesis,
+  numpy,
   pydantic,
   pytestCheckHook,
-  srsly,
+
+  # passthru
+  nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "confection";
-  version = "0.1.5";
-  format = "setuptools";
+  version = "1.2.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "confection";
-    tag = "v${version}";
-    hash = "sha256-1XIo9Hg4whYS1AkFeX8nVnpv+IvnpmyydHYdVYS0xZc=";
+    tag = "release-v${finalAttrs.version}";
+    hash = "sha256-C7TAfr7Xq4C+JJI7/XWX1mTf2IvvOQT+q/nnGojhbFU=";
   };
 
-  propagatedBuildInputs = [
-    pydantic
-    srsly
+  build-system = [
+    setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "confection" ];
 
+  nativeCheckInputs = [
+    catalogue
+    hypothesis
+    numpy
+    pydantic
+    pytestCheckHook
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release-v(.*)"
+      ];
+    };
+  };
+
   meta = {
     description = "Library that offers a configuration system";
     homepage = "https://github.com/explosion/confection";
-    changelog = "https://github.com/explosion/confection/releases/tag/v${version}";
+    changelog = "https://github.com/explosion/confection/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
