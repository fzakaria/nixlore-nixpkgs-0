From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.terminaltables3: 4.0.0-unstable-2024-07-21 -> 4.1.0
Date: Sat, 14 Nov 2026 09:05:29 +0000
Message-ID: <588032.patch.7f8e6fd3f2f8@nixpkgs.nixlore.dev>
In-Reply-To: <588032@nixpkgs.nixlore.dev>
References: <588032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588032/commits/7f8e6fd3f2f86e72e4d3053db6a90386916903b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matthewdeanmartin/terminaltables3/blob/v4.1.0/CHANGELOG.md
---
 .../python-modules/terminaltables3/default.nix     | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
index 5ddd2375ba28..0b0e200eeb1d 100644
--- a/pkgs/development/python-modules/terminaltables3/default.nix
+++ b/pkgs/development/python-modules/terminaltables3/default.nix
@@ -5,27 +5,29 @@
   colorclass,
   fetchFromGitHub,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
   termcolor,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "terminaltables3";
-  version = "4.0.0-unstable-2024-07-21";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matthewdeanmartin";
     repo = "terminaltables3";
-    #tag = "v${version}";
-    rev = "f1c465b36eb9b91a984d8864b21376e7c37075b8";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UcEovh1Eb4QNPwLGDjCphPlJSSkOdhCJ2fK3tuSWOTc=";
   };
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   nativeCheckInputs = [
     colorama
     colorclass
@@ -48,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Generate simple tables in terminals from a nested list of strings";
     homepage = "https://github.com/matthewdeanmartin/terminaltables3";
-    changelog = "https://github.com/matthewdeanmartin/terminaltables3/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/matthewdeanmartin/terminaltables3/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
