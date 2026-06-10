From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylacus: 1.21.3 -> 1.24.4
Date: Wed, 10 Jun 2026 18:22:44 +0000
Message-ID: <530458.patch.4949162ecbc0@nixpkgs.nixlore.dev>
In-Reply-To: <530458@nixpkgs.nixlore.dev>
References: <530458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530458/commits/4949162ecbc0ab1f2b8a3e908d4607bca72fc4ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ail-project/PyLacus/releases/tag/v1.24.4
---
 pkgs/development/python-modules/pylacus/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylacus/default.nix b/pkgs/development/python-modules/pylacus/default.nix
index ada67fdb2fcc..4cedb1b119a2 100644
--- a/pkgs/development/python-modules/pylacus/default.nix
+++ b/pkgs/development/python-modules/pylacus/default.nix
@@ -2,25 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  lookyloo-models,
   poetry-core,
+  pydantic,
   requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pylacus";
-  version = "1.21.3";
+  version = "1.24.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "PyLacus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQsrrifoDnNrliRoDoJtTgFMu8FjgSmm3Td4HXrLjwQ=";
+    hash = "sha256-qrHYEt837BN24ds63TdHdhfhthYlm9spBKONyTYFePg=";
   };
 
   build-system = [ poetry-core ];
 
-  dependencies = [ requests ];
+  dependencies = [
+    lookyloo-models
+    pydantic
+    requests
+  ];
 
   # Tests require network access
   doCheck = false;
