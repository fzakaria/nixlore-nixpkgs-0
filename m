From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-ydoc: 3.3.4 -> 3.4.0
Date: Mon, 09 Feb 2026 21:38:55 +0000
Message-ID: <488864.patch.4291d4786c73@nixpkgs.nixlore.dev>
In-Reply-To: <488864@nixpkgs.nixlore.dev>
References: <488864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488864/commits/4291d4786c73583ec7596e00258f33cc6008f319
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-ydoc/default.nix   | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-ydoc/default.nix b/pkgs/development/python-modules/jupyter-ydoc/default.nix
index 421e16fbe59d..b4b308884694 100644
--- a/pkgs/development/python-modules/jupyter-ydoc/default.nix
+++ b/pkgs/development/python-modules/jupyter-ydoc/default.nix
@@ -8,24 +8,25 @@
   hatchling,
 
   # dependencies
+  anyio,
   pycrdt,
-  pytestCheckHook,
 
   # tests
   pycrdt-websocket,
+  pytestCheckHook,
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyter-ydoc";
-  version = "3.3.4";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-server";
     repo = "jupyter_ydoc";
-    tag = "v${version}";
-    hash = "sha256-hcIBLhwRLyDdl7LemK8Et10aS2AVPM0wmHAcnmpA9Zg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k6qrkXnrz6gunqh6bx5/fLLfBBQOYJVOnJifP3aRmLI=";
   };
 
   build-system = [
@@ -33,7 +34,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = [ pycrdt ];
+  dependencies = [
+    anyio
+    pycrdt
+  ];
 
   pythonImportsCheck = [ "jupyter_ydoc" ];
 
@@ -47,10 +51,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/jupyter-server/jupyter_ydoc/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/jupyter-server/jupyter_ydoc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Document structures for collaborative editing using Yjs/pycrdt";
     homepage = "https://github.com/jupyter-server/jupyter_ydoc";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.jupyter ];
   };
-}
+})
