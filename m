From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.dvc-gdrive: modernize
Date: Sun, 01 Mar 2026 10:05:28 +0000
Message-ID: <495478.patch.6bc511477136@nixpkgs.nixlore.dev>
In-Reply-To: <495478@nixpkgs.nixlore.dev>
References: <495478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495478/commits/6bc511477136a66a8d55404e27fcba7a857c7b0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-gdrive/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-gdrive/default.nix b/pkgs/development/python-modules/dvc-gdrive/default.nix
index 722c1d12e454..b8c4dbcf6061 100644
--- a/pkgs/development/python-modules/dvc-gdrive/default.nix
+++ b/pkgs/development/python-modules/dvc-gdrive/default.nix
@@ -8,7 +8,7 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dvc-gdrive";
   version = "3.0.1";
   pyproject = true;
@@ -16,16 +16,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvc-gdrive";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-oqHSMmwfR24ydJlpXGI3cCxIlF0BwNdgje5zKa0c7FA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dvc
     pydrive2
   ];
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Drive plugin for DVC";
     homepage = "https://github.com/iterative/dvc-gdrive";
-    changelog = "https://github.com/iterative/dvc-gdrive/releases/tag/${version}";
+    changelog = "https://github.com/iterative/dvc-gdrive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
