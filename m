From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ufonormalizer: modernize
Date: Sat, 25 Jul 2026 15:38:41 +0000
Message-ID: <545641.patch.da9294b26c13@nixpkgs.nixlore.dev>
In-Reply-To: <545641@nixpkgs.nixlore.dev>
References: <545641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545641/commits/da9294b26c135a3314c953f01076cb3ef2acbaad
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ufonormalizer/default.nix         | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ufonormalizer/default.nix b/pkgs/development/python-modules/ufonormalizer/default.nix
index fedc407899df..cfc05699d058 100644
--- a/pkgs/development/python-modules/ufonormalizer/default.nix
+++ b/pkgs/development/python-modules/ufonormalizer/default.nix
@@ -6,14 +6,16 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ufonormalizer";
   version = "0.6.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-TFcVu5SDgfLGQa+CuUk4rSQtm1Nl3RxbfOPXVVaibDo=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-TFcVu5SDgfLGQa+CuUk4rSQtm1Nl3RxbfOPXVVaibDo=";
     extension = "zip";
   };
 
@@ -22,6 +24,8 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  pythonImportsCheck = [ "ufonormalizer" ];
+
   meta = {
     description = "Script to normalize the XML and other data inside of a UFO";
     mainProgram = "ufonormalizer";
@@ -29,4 +33,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
