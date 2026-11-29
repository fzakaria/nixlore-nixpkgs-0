From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bytecode: 0.19.1 -> 0.19.2
Date: Sun, 29 Nov 2026 15:45:43 +0000
Message-ID: <595091.patch.939aa535f019@nixpkgs.nixlore.dev>
In-Reply-To: <595091@nixpkgs.nixlore.dev>
References: <595091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595091/commits/939aa535f019ca97e992c8a5c6b95195e9418851
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bytecode/default.nix           | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
index a6a6426523ee..869131a05c4a 100644
--- a/pkgs/development/python-modules/bytecode/default.nix
+++ b/pkgs/development/python-modules/bytecode/default.nix
@@ -1,31 +1,36 @@
 {
-  lib,
   buildPythonPackage,
+  hatch-vcs,
+  hatchling,
   fetchFromGitHub,
+  lib,
   pytestCheckHook,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "bytecode";
-  version = "0.19.1";
+  version = "0.19.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthieuDartiailh";
     repo = "bytecode";
     tag = version;
-    hash = "sha256-RllKrP5oEmpSH8PTCct8t0uuLDnB57LOzkIELA79gTI=";
+    hash = "sha256-UyIFc+bYjMuzRdgqhCKvLBj9ACLnrU4Neb5lVZfsl6g=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "bytecode" ];
 
   meta = {
-    homepage = "https://github.com/vstinner/bytecode";
+    homepage = "https://bytecode.readthedocs.io";
     description = "Python module to generate and modify bytecode";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ raboof ];
