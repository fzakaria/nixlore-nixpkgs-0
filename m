From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pytest-check: migrate to finalAttrs
Date: Thu, 26 Nov 2026 00:12:36 +0000
Message-ID: <593358.patch.563359a88249@nixpkgs.nixlore.dev>
In-Reply-To: <593358@nixpkgs.nixlore.dev>
References: <593358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593358/commits/563359a88249b28b0bfa06347a35019a466048f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4781e4d28cebd3074cb13b6bb3ce2487c50c6d89)
---
 pkgs/development/python-modules/pytest-check/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 12896112352c..f62168c4bbb1 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -7,14 +7,14 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-check";
   version = "3.0.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytest_check";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-4qqQtni2ouD0K1/gNAUcmGdFDJmz5hOTBwpOSAwyulc=";
   };
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest plugin allowing multiple failures per test";
     homepage = "https://github.com/okken/pytest-check";
-    changelog = "https://github.com/okken/pytest-check/releases/tag/${version}";
+    changelog = "https://github.com/okken/pytest-check/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ flokli ];
   };
-}
+})
