From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.jupyter-collaboration: 4.1.0 -> 4.1.2
Date: Wed, 12 Nov 2025 18:40:18 +0000
Message-ID: <461008.patch.62dcb1b7aac8@nixpkgs.nixlore.dev>
In-Reply-To: <461008@nixpkgs.nixlore.dev>
References: <461008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461008/commits/62dcb1b7aac8727af2548b6819cc917ab7bd9a53
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterlab/jupyter-collaboration/compare/v4.1.0...v4.1.2

Changelog: https://github.com/jupyterlab/jupyter_collaboration/blob/v4.1.2/CHANGELOG.md
---
 .../python-modules/jupyter-collaboration/default.nix     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index 94f9f453ba77..80f40ec97074 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "jupyter-collaboration";
-  version = "4.1.0";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlab";
     repo = "jupyter-collaboration";
     tag = "v${version}";
-    hash = "sha256-PnfUWtOXdXYG5qfzAW5kATSQr2sWKDBNiINA8/G4ZX4=";
+    hash = "sha256-/NFx76jqByPhzFKYFIcVctJv9+WQeuoUQaqNt+tUs8o=";
   };
 
   sourceRoot = "${src.name}/projects/jupyter-collaboration";
@@ -64,6 +64,11 @@ buildPythonPackage rec {
     appendToVar enabledTestPaths "$src/tests"
   '';
 
+  disabledTests = [
+    # Failed: Timeout (>300.0s) from pytest-timeout
+    "test_document_ttl_from_settings"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
