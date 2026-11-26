From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pytest-check: build from github
Date: Thu, 26 Nov 2026 00:12:39 +0000
Message-ID: <593358.patch.31ea25d342f7@nixpkgs.nixlore.dev>
In-Reply-To: <593358@nixpkgs.nixlore.dev>
References: <593358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593358/commits/31ea25d342f7514cd9f836f806670af117395879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba11083408e896b5a64c66e6ab71136780443ec8)
---
 .../python-modules/pytest-check/default.nix         | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 86b60ba28aea..50f9965f27fb 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytest,
   pytestCheckHook,
@@ -13,10 +13,11 @@ buildPythonPackage (finalAttrs: {
   version = "3.0.3";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pytest_check";
-    inherit (finalAttrs) version;
-    hash = "sha256-4qqQtni2ouD0K1/gNAUcmGdFDJmz5hOTBwpOSAwyulc=";
+  src = fetchFromGitHub {
+    owner = "okken";
+    repo = "pytest-check";
+    tag = finalAttrs.version;
+    hash = "sha256-jrI9F9K/51Jl8unp53TB+CrYahhQz5zZH7ulBaISNSU=";
   };
 
   build-system = [ hatchling ];
@@ -35,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Pytest plugin allowing multiple failures per test";
     homepage = "https://github.com/okken/pytest-check";
-    changelog = "https://github.com/okken/pytest-check/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/okken/pytest-check/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       flokli
