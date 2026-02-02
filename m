From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pytest-assume: migrate to finalAttrs
Date: Mon, 02 Feb 2026 01:36:27 +0000
Message-ID: <486120.patch.65f2cd8984a9@nixpkgs.nixlore.dev>
In-Reply-To: <486120@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120/commits/65f2cd8984a9494a48bc31e420e3b09e88ca7029
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-assume/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-assume/default.nix b/pkgs/development/python-modules/pytest-assume/default.nix
index 511302b28483..4c344372f157 100644
--- a/pkgs/development/python-modules/pytest-assume/default.nix
+++ b/pkgs/development/python-modules/pytest-assume/default.nix
@@ -8,7 +8,7 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-assume";
   version = "2.4.3";
   pyproject = true;
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "astraw38";
     repo = "pytest-assume";
-    tag = "v${version}";
-    sha256 = "sha256-QIwETun/n8SnBzK/axWiVTcuWiJ0ph3+2pQYVRMmVWI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QIwETun/n8SnBzK/axWiVTcuWiJ0ph3+2pQYVRMmVWI=";
   };
 
   build-system = [ setuptools ];
@@ -33,8 +33,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest plugin that allows multiple failures per test";
     homepage = "https://github.com/astraw38/pytest-assume";
-    changelog = "https://github.com/astraw38/pytest-assume/releases/tag/${src.tag}";
+    changelog = "https://github.com/astraw38/pytest-assume/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jfr ];
   };
-}
+})
