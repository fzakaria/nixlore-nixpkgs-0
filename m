From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Fri, 30 Jan 2026 16:20:29 +0000
Message-ID: <485393.patch.84d42c6d5edd@nixpkgs.nixlore.dev>
In-Reply-To: <485393@nixpkgs.nixlore.dev>
References: <485393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485393/commits/84d42c6d5edda3577dd7ab621fb0679933ca3025
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gdsfactory/kfactory/releases/tag/v2.1.0
https://github.com/gdsfactory/kfactory/releases/tag/v2.2.0
https://github.com/gdsfactory/kfactory/releases/tag/v2.3.0
---
 .../python-modules/kfactory/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
index 5e0c219ee589..a2d45a08560b 100644
--- a/pkgs/development/python-modules/kfactory/default.nix
+++ b/pkgs/development/python-modules/kfactory/default.nix
@@ -30,22 +30,22 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kfactory";
-  version = "2.0.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gdsfactory";
     repo = "kfactory";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     # kfactory uses `.git` to infer the project directory.
     # https://github.com/gdsfactory/kfactory/blob/v2.0.0/src/kfactory/conf.py#L318-L327
     # Otherwise, tests fail with:
     # assert kf.config.project_dir is not None
     # E   AssertionError: assert None is not None
     leaveDotGit = true;
-    hash = "sha256-eZRNUb2Qw2HcR2W1pf15ulEt7ZCJwi60SuGdte/cG8E=";
+    hash = "sha256-6z2JlndmuegpCAf74YRa/qVVjFOWv1Xy3dabeWlOmbs=";
   };
 
   build-system = [
@@ -55,7 +55,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "pydantic"
+    "klayout"
   ];
+
   dependencies = [
     aenum
     cachetools
@@ -143,8 +145,8 @@ buildPythonPackage rec {
   meta = {
     description = "KLayout API implementation of gdsfactory";
     homepage = "https://github.com/gdsfactory/kfactory";
-    changelog = "https://github.com/gdsfactory/kfactory/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/gdsfactory/kfactory/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fbeffa ];
   };
-}
+})
