From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mutf8: 1.0.6 -> 1.1.1
Date: Wed, 05 Aug 2026 07:53:46 +0000
Message-ID: <549435.patch.04ea019107e5@nixpkgs.nixlore.dev>
In-Reply-To: <549435@nixpkgs.nixlore.dev>
References: <549435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549435/commits/04ea019107e5c54115c85b3e877aa7857aec38ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TkTech/mutf8/compare/v1.1.1...v1.1.1

Changelog: https://github.com/TkTech/mutf8/releases/tag/v1.1.1
---
 .../python-modules/mutf8/default.nix          | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mutf8/default.nix b/pkgs/development/python-modules/mutf8/default.nix
index 5b0df9f9b3c7..256a5f1e7a1e 100644
--- a/pkgs/development/python-modules/mutf8/default.nix
+++ b/pkgs/development/python-modules/mutf8/default.nix
@@ -2,22 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytest,
+  pyprojectVersionPatchHook,
+  pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mutf8";
-  version = "1.0.6";
-  format = "setuptools";
+  version = "1.1.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TkTech";
     repo = "mutf8";
-    rev = "v${version}";
-    hash = "sha256-4Ojn3t0EbOVdrYEiY8JegJuvW9sz8jt9tKFwOluiGQo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vtfdik+g2jnadslfthGXJWJidzR1BJibod10Wla6lSg=";
   };
 
-  nativeCheckInputs = [ pytest ];
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
 
   checkPhase = ''
     # Using pytestCheckHook results in test failures
@@ -29,7 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Fast MUTF-8 encoder & decoder";
     homepage = "https://github.com/TkTech/mutf8";
+    changelog = "https://github.com/TkTech/mutf8/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
