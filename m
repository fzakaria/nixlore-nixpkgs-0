From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.coconut: 3.2.0 -> 3.3.1
Date: Fri, 04 Dec 2026 05:03:16 +0000
Message-ID: <597338.patch.68c288395594@nixpkgs.nixlore.dev>
In-Reply-To: <597338@nixpkgs.nixlore.dev>
References: <597338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597338/commits/68c2883955949b428c3d1541f4ff8bf1cf109216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/evhub/coconut/compare/v3.2.0...v3.3.1

Changelog: https://github.com/evhub/coconut/releases/tag/v3.3.1
(cherry picked from commit f8560a9da3f041e99e995e74f40367dd5e2dea86)
---
 pkgs/development/python-modules/coconut/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
index 8f0e5c129ab4..27e1419669ea 100644
--- a/pkgs/development/python-modules/coconut/default.nix
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -20,21 +20,21 @@
 
 buildPythonPackage rec {
   pname = "coconut";
-  version = "3.2.0";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "evhub";
     repo = "coconut";
     tag = "v${version}";
-    hash = "sha256-3L5n0nOE8NMXw2tPWjxDCWnHH94yecdnjQ+GBsxt08c=";
+    hash = "sha256-OluLd1kGZCo6oNlCnvKxBM7YpK09kDMVq0ZiWoGTANE=";
   };
 
-  disabled = pythonAtLeast "3.13";
+  disabled = pythonAtLeast "3.14";
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     anyio
     async-generator
     cpyparsing
