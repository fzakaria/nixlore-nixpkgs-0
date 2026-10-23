From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hsluv: 5.0.4 -> 5.0.5
Date: Fri, 23 Oct 2026 20:30:13 +0000
Message-ID: <578037.patch.935334ea695a@nixpkgs.nixlore.dev>
In-Reply-To: <578037@nixpkgs.nixlore.dev>
References: <578037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578037/commits/935334ea695adcd5d5f7085fbdbe34fd17cb0e67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hsluv/hsluv-python/compare/v5.0.4...v5.0.5

Changelog: https://github.com/hsluv/hsluv-python/blob/v5.0.5/CHANGELOG.md
---
 pkgs/development/python-modules/hsluv/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hsluv/default.nix b/pkgs/development/python-modules/hsluv/default.nix
index c86fca46e197..2819701da171 100644
--- a/pkgs/development/python-modules/hsluv/default.nix
+++ b/pkgs/development/python-modules/hsluv/default.nix
@@ -3,20 +3,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "hsluv";
-  version = "5.0.4";
-  format = "setuptools";
+  version = "5.0.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hsluv";
     repo = "hsluv-python";
-    rev = "v${version}";
-    hash = "sha256-bjivmPTU3Gp3pcC0ru4GSZANdhPqS1QSTMeiPGN8GCI=";
+    tag = "v${version}";
+    hash = "sha256-M2oELRuDwsFgmywtTLiTaL86ANh4gn9W7hwjDlgiMRo=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "hsluv" ];
@@ -24,6 +27,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of HSLuv";
     homepage = "https://github.com/hsluv/hsluv-python";
+    changelog = "https://github.com/hsluv/hsluv-python/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
