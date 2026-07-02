From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shutilwhich: modernize
Date: Thu, 02 Jul 2026 07:17:57 +0000
Message-ID: <537703.patch.4def1cade897@nixpkgs.nixlore.dev>
In-Reply-To: <537703@nixpkgs.nixlore.dev>
References: <537703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537703/commits/4def1cade897e70401e0336aeb703bf78eab7e1e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shutilwhich/default.nix     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
index ecaebe4f935b..aeb7310f57e4 100644
--- a/pkgs/development/python-modules/shutilwhich/default.nix
+++ b/pkgs/development/python-modules/shutilwhich/default.nix
@@ -3,28 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  pytest,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "shutilwhich";
   version = "1.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mbr";
     repo = "shutilwhich";
-    rev = version;
-    sha256 = "05fwcjn86w8wprck04iv1zccfi39skdf0lhwpb4b9gpvklyc9mj0";
+    tag = finalAttrs.version;
+    hash = "sha256-QNbEPJ37vrTIuhxS4NrUaUTH2A87EjBZvhxxg6xk3BU=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytest ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    pytest -rs
-  '';
+  pythonImportsCheck = [ "shutilwhich" ];
 
   meta = {
     description = "Backport of shutil.which";
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/mbr/shutilwhich";
     maintainers = with lib.maintainers; [ multun ];
   };
-}
+})
