From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flatten-dict: modernize
Date: Wed, 06 May 2026 18:34:47 +0000
Message-ID: <517402.patch.c6676ce80547@nixpkgs.nixlore.dev>
In-Reply-To: <517402@nixpkgs.nixlore.dev>
References: <517402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517402/commits/c6676ce80547f5b5f74d7ae6314cbe13aacb5df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flatten-dict/default.nix          | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flatten-dict/default.nix b/pkgs/development/python-modules/flatten-dict/default.nix
index c9a55c0b5e58..03b699b3d593 100644
--- a/pkgs/development/python-modules/flatten-dict/default.nix
+++ b/pkgs/development/python-modules/flatten-dict/default.nix
@@ -4,10 +4,9 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
-  six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flatten-dict";
   version = "0.5.0";
   pyproject = true;
@@ -15,13 +14,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ianlini";
     repo = "flatten-dict";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-wzCuTnLOOeybhBPcyyPNPKWoJBHwaKkmARTzlg87wtU=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [ six ];
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -30,7 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for flattening and unflattening dict-like objects";
     homepage = "https://github.com/ianlini/flatten-dict";
+    changelog = "https://github.com/ianlini/flatten-dict/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
