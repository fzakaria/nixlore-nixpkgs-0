From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-semantic-interfaces: allow build on python 3.14
Date: Mon, 02 Nov 2026 21:19:14 +0000
Message-ID: <582417.patch.ee68c5c54cc4@nixpkgs.nixlore.dev>
In-Reply-To: <582417@nixpkgs.nixlore.dev>
References: <582417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582417/commits/ee68c5c54cc4c470e6da3a13f12289568096e573
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pydantic 2 enabled in https://github.com/dbt-labs/dbt-semantic-interfaces/commit/6e1a21d8bde0730b192ccea65a50d0f6d60ae970
---
 .../python-modules/dbt-semantic-interfaces/default.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
index 0c9ea7040cce..d69649a698f2 100644
--- a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
+++ b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
@@ -22,10 +22,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.10.5";
   pyproject = true;
 
-  # This project uses pydantic.v1 which doesn't support Python 3.14 or later:
-  # https://pydantic.dev/articles/pydantic-v2-12-release#support-for-python-314
-  disabled = pythonAtLeast "3.14";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-semantic-interfaces";
@@ -34,6 +30,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "click"
     "importlib-metadata"
     "more-itertools"
   ];
