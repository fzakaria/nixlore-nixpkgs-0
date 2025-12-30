From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asttokens: 3.0.0-unstable-2025-11-08 -> 3.0.1
Date: Tue, 30 Dec 2025 20:55:46 +0000
Message-ID: <475409.patch.28c7ec91382f@nixpkgs.nixlore.dev>
In-Reply-To: <475409@nixpkgs.nixlore.dev>
References: <475409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475409/commits/28c7ec91382fcae46e248ae04b28742f4ecfc2ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gristlabs/asttokens/releases/tag/v3.0.1
---
 .../development/python-modules/asttokens/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/asttokens/default.nix b/pkgs/development/python-modules/asttokens/default.nix
index a1f257bc5c8b..e58acfa977d5 100644
--- a/pkgs/development/python-modules/asttokens/default.nix
+++ b/pkgs/development/python-modules/asttokens/default.nix
@@ -7,20 +7,18 @@
   setuptools-scm,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "asttokens";
-  version = "3.0.0-unstable-2025-11-08";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gristlabs";
     repo = "asttokens";
-    rev = "f859c055e8453650e1987c5aefaaec36582d3a07";
-    hash = "sha256-dHtKyd5rj1Y7m1vTL9toyQ+GLV5fBNUFNkBM9t4e8yM=";
+    tag = "v${version}";
+    hash = "sha256-1qkkNpjX89TmGD0z0KA2y+UbiHuEOaXzZ6hs9nw7EeM=";
   };
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "3.0.0";
-
   build-system = [ setuptools-scm ];
 
   nativeCheckInputs = [
@@ -43,6 +41,8 @@ buildPythonPackage {
   meta = {
     description = "Annotate Python AST trees with source text and token information";
     homepage = "https://github.com/gristlabs/asttokens";
+    changelog = "https://github.com/gristlabs/asttokens/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
 }
