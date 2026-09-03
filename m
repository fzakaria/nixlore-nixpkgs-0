From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nh3: 0.3.2 -> 0.3.7
Date: Thu, 03 Sep 2026 14:18:57 +0000
Message-ID: <559540.patch.ed8a3499181f@nixpkgs.nixlore.dev>
In-Reply-To: <559540@nixpkgs.nixlore.dev>
References: <559540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559540/commits/ed8a3499181f4c87e29a5b04042231e680093e82
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/messense/nh3/compare/v0.3.2...v0.3.7
---
 .../python-modules/nh3/default.nix            | 43 +++++++++----------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/nh3/default.nix b/pkgs/development/python-modules/nh3/default.nix
index 5633dfe6d97b..5592c3cb2646 100644
--- a/pkgs/development/python-modules/nh3/default.nix
+++ b/pkgs/development/python-modules/nh3/default.nix
@@ -1,37 +1,35 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  rustPlatform,
-  libiconv,
   fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
 }:
-let
+
+buildPythonPackage (finalAttrs: {
   pname = "nh3";
-  version = "0.3.2";
+  version = "0.3.7";
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "messense";
     repo = "nh3";
-    rev = "v${version}";
-    hash = "sha256-2D8ZLmVRA+SuMqeUsSXyY+0zlgqp7TSRyQuJMjmRVFk=";
-  };
-in
-buildPythonPackage {
-  inherit pname version src;
-  pyproject = true;
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-dN6zdwMGh8stgDuGiO+T/ZZ3/3P9Wu/gUw5gHJ1pPGA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ta3si1wiRmKQbpbDiu7+WM2pa1AfK3pYSd+Hf8xL5ss=";
   };
 
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
+  build-system = with rustPlatform; [
     maturinBuildHook
+    cargoSetupHook
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Fp8DaZp5LdaqPH9HUExxdjSJlM0IkkkZn0Owc4k4G0c=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "nh3" ];
@@ -39,7 +37,8 @@ buildPythonPackage {
   meta = {
     description = "Python binding to Ammonia HTML sanitizer Rust crate";
     homepage = "https://github.com/messense/nh3";
+    changelog = "https://github.com/messense/nh3/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
+    maintainers = with lib.maintainers; [ happysalada erictapen ];
   };
-}
+})
