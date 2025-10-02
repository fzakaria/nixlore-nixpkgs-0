From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: 1.2.8 -> 1.3.2-unstable-2025-09-29; unbreak; modernize
Date: Thu, 02 Oct 2025 02:15:00 +0000
Message-ID: <447878.patch.cf01a2caf854@nixpkgs.nixlore.dev>
In-Reply-To: <447878@nixpkgs.nixlore.dev>
References: <447878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447878/commits/cf01a2caf8547c96545348637b0a62dc527617ca
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zeek/zeekscript/compare/v1.2.8...f0fa5746633a709759a94695fcc81b43feb8e2d9

Changelog: https://github.com/zeek/zeekscript/blob/f0fa5746633a709759a94695fcc81b43feb8e2d9/CHANGES
---
 pkgs/by-name/ze/zeekscript/package.nix | 35 ++++++++++++++------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index fc81ec1b707c..1570a8149ee9 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -1,32 +1,36 @@
 {
   lib,
   python3,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.2.8";
+  version = "1.3.2-unstable-2025-09-29";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-v0PJY0Ahxa4k011AwtWSIAWBXvt3Aybrd382j1SIT6M=";
+  src = fetchFromGitHub {
+    owner = "zeek";
+    repo = "zeekscript";
+    rev = "f0fa5746633a709759a94695fcc81b43feb8e2d9";
+    hash = "sha256-g4Iv9xw6Owuqi+UudRzWatK09mjNDWdp0cBvH7iuV+U=";
   };
 
-  postPatch = ''
-    sed -i '/name = "zeekscript"/a version = "${version}"' pyproject.toml
-  '';
+  build-system = with python3.pkgs; [ setuptools ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-    wheel
+  dependencies = with python3.pkgs; [
+    argcomplete
+    tree-sitter
+    tree-sitter-zeek
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    tree-sitter
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    pytest-cov-stub
   ];
 
+  checkInputs = with python3.pkgs; [ syrupy ];
+
   pythonImportsCheck = [
     "zeekscript"
   ];
@@ -34,13 +38,12 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Zeek script formatter and analyzer";
     homepage = "https://github.com/zeek/zeekscript";
-    changelog = "https://github.com/zeek/zeekscript/blob/v${version}/CHANGES";
+    changelog = "https://github.com/zeek/zeekscript/blob/${src.rev}/CHANGES";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       fab
       tobim
+      mdaniels5757
     ];
-    # Incompatible with tree-sitter > 0.21.
-    broken = true;
   };
 }
