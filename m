From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.color-parser-py: migrate to finalAttrs
Date: Tue, 26 May 2026 05:58:20 +0000
Message-ID: <524324.patch.800c51ccfc0b@nixpkgs.nixlore.dev>
In-Reply-To: <524324@nixpkgs.nixlore.dev>
References: <524324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524324/commits/800c51ccfc0b4794cbf9a312ebacb17270ef6784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/color-parser-py/default.nix           | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/color-parser-py/default.nix b/pkgs/development/python-modules/color-parser-py/default.nix
index 50746001ec3b..77862d5041ae 100644
--- a/pkgs/development/python-modules/color-parser-py/default.nix
+++ b/pkgs/development/python-modules/color-parser-py/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "color-parser-py";
   version = "0.1.7";
   pyproject = true;
@@ -14,12 +14,12 @@ buildPythonPackage rec {
   # PyPI has Cargo.lock
   src = fetchPypi {
     pname = "color_parser_py";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-C3Q9vaOa/SE0PtQu5Gw/sk1JMRIlhgbA5VTW+2aC5dU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-nyl0Nmf0DNLH3j2XrTTO1u3erBCbRyp/xO0w/USjDHE=";
   };
 
@@ -38,7 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for color parsing and conversion";
     homepage = "https://github.com/rusiaaman/color-parser-py";
+    changelog = "https://github.com/rusiaaman/color-parser-py/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ aleksana ];
   };
-}
+})
