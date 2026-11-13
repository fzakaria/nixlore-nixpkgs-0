From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.latexify-py: add pyprojectVersionPatchHook
Date: Fri, 13 Nov 2026 19:40:01 +0000
Message-ID: <587812.patch.d9299f71831d@nixpkgs.nixlore.dev>
In-Reply-To: <587812@nixpkgs.nixlore.dev>
References: <587812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587812/commits/d9299f71831dc56b234c2c4b59e49dd56c60aa68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latexify-py/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/latexify-py/default.nix b/pkgs/development/python-modules/latexify-py/default.nix
index c647d7159e59..61d455337ac2 100644
--- a/pkgs/development/python-modules/latexify-py/default.nix
+++ b/pkgs/development/python-modules/latexify-py/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   dill,
   fetchFromGitHub,
   hatchling,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [ dill ];
 
   nativeCheckInputs = [ pytestCheckHook ];
