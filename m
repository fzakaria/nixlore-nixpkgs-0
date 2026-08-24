From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schema-salad: 8.9.20260327095315 -> 8.10.20260814121804
Date: Mon, 24 Aug 2026 18:41:55 +0000
Message-ID: <556151.patch.713cc4f2f46e@nixpkgs.nixlore.dev>
In-Reply-To: <556151@nixpkgs.nixlore.dev>
References: <556151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556151/commits/713cc4f2f46e173ac6d5ba7ce566e0fac03fafd8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/schema_salad/releases/tag/8.10.20260814121804
---
 pkgs/development/python-modules/schema-salad/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index cecebf5fdc9e..36114982860a 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "schema-salad";
-  version = "8.9.20260327095315";
+  version = "8.10.20260814121804";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "schema_salad";
     tag = version;
-    hash = "sha256-j3jevOMsNHT9+HI/8MD4MUwj+IHUisKMs/OA5wpweao=";
+    hash = "sha256-82124Xb4fOl0CjaE/FVbf8V1adtVw2dVpifql6xUB2k=";
   };
 
   pythonRelaxDeps = [ "mistune" ];
@@ -37,8 +37,7 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace-fail 'pytest_runner + ["setuptools_scm>=8.0.4,<11"]' '["setuptools_scm"]'
     substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools_scm[toml]>=8.0.4,<11"' '"setuptools_scm[toml]"' \
-      --replace-fail "mypy[mypyc]==1.19.1" "mypy"
+      --replace-fail '"setuptools_scm[toml]>=8.0.4,<11"' '"setuptools_scm[toml]"'
     sed -i "/black>=/d" pyproject.toml
   '';
 
