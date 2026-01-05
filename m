From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytest-gitconfig: migrate to finalAttrs
Date: Mon, 05 Jan 2026 12:20:17 +0000
Message-ID: <477130.patch.4ae70791c380@nixpkgs.nixlore.dev>
In-Reply-To: <477130@nixpkgs.nixlore.dev>
References: <477130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477130/commits/4ae70791c38066e24d84d39b8385bbf3ec4a4360
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-gitconfig/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-gitconfig/default.nix b/pkgs/development/python-modules/pytest-gitconfig/default.nix
index ed815f658cf6..a243a4063291 100644
--- a/pkgs/development/python-modules/pytest-gitconfig/default.nix
+++ b/pkgs/development/python-modules/pytest-gitconfig/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-gitconfig";
   version = "0.9.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "noirbizarre";
     repo = "pytest-gitconfig";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-z3W9AL74i47k/eYCbFMn3foVaD2h7lFrGzyOnbDwkyc=";
   };
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest gitconfig sandbox";
     homepage = "https://github.com/noirbizarre/pytest-gitconfig";
-    changelog = "https://github.com/noirbizarre/pytest-gitconfig/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/noirbizarre/pytest-gitconfig/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
