From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.model-bakery: 1.21.0 -> 1.23.0
Date: Wed, 21 Jan 2026 07:09:47 +0000
Message-ID: <482187.patch.58dc05acd441@nixpkgs.nixlore.dev>
In-Reply-To: <482187@nixpkgs.nixlore.dev>
References: <482187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482187/commits/58dc05acd441a8889f840022a982dd8d6cef781a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/model-bakers/model_bakery/blob/1.23.0/CHANGELOG.md
---
 .../python-modules/model-bakery/default.nix     | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/model-bakery/default.nix b/pkgs/development/python-modules/model-bakery/default.nix
index 943ecaa24486..79e11616e2dc 100644
--- a/pkgs/development/python-modules/model-bakery/default.nix
+++ b/pkgs/development/python-modules/model-bakery/default.nix
@@ -1,26 +1,31 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
   django,
-  pytestCheckHook,
+  fetchFromGitHub,
   pytest-django,
+  pytestCheckHook,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "model-bakery";
-  version = "1.21.0";
+  version = "1.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "model-bakers";
     repo = "model_bakery";
     tag = version;
-    hash = "sha256-BB/CaVDkqL51WvFC+GRWV3z3jHUQrW1KtIuHUn4acHw=";
+    hash = "sha256-AwdHsysCaxSS6+dH1gO7dyV2Q4PIA84Mc810KNrqP/g=";
   };
 
-  build-system = [ hatchling ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.26,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [ django ];
 
