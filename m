From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytenable: 26.6.1 -> 26.8.1
Date: Fri, 28 Aug 2026 14:59:43 +0000
Message-ID: <557419.patch.251f16d1f3af@nixpkgs.nixlore.dev>
In-Reply-To: <557419@nixpkgs.nixlore.dev>
References: <557419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557419/commits/251f16d1f3aff5a7490ecce5990c72ea6f0570d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tenable/pyTenable/releases/tag/v26.8.1
---
 pkgs/development/python-modules/pytenable/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 54ae46e4aa26..6a43e922c8af 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -10,6 +10,7 @@
   marshmallow,
   pydantic-extra-types,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytest-datafiles,
   pytest-vcr,
@@ -28,13 +29,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytenable";
-  version = "26.6.1";
+  version = "26.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenable";
     repo = "pyTenable";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-KRZbrJgIxdNAnlmP7Ww/JasoDJqJZkBkd0qXm9gfXp4=";
   };
 
@@ -46,6 +47,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     arrow
     cryptography
