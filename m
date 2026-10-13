From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.py-expression-eval: migrate to pyproject
Date: Tue, 13 Oct 2026 21:05:14 +0000
Message-ID: <573768.patch.d3793168c104@nixpkgs.nixlore.dev>
In-Reply-To: <573768@nixpkgs.nixlore.dev>
References: <573768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573768/commits/d3793168c1048b9e91f764ed447cec9737ea1b30
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-expression-eval/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-expression-eval/default.nix b/pkgs/development/python-modules/py-expression-eval/default.nix
index 372dca842227..7709002c19e1 100644
--- a/pkgs/development/python-modules/py-expression-eval/default.nix
+++ b/pkgs/development/python-modules/py-expression-eval/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "py-expression-eval";
   version = "0.3.14";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "axiacore";
@@ -16,6 +17,8 @@ buildPythonPackage rec {
     hash = "sha256-YxhZd8V6ofphcNdcbBbrT5mc37O9c6W1mfhsvFVC+KM=";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     homepage = "https://github.com/AxiaCore/py-expression-eval/";
     description = "Python Mathematical Expression Evaluator";
