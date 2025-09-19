From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.sqlglot: add missing test dependencies
Date: Fri, 19 Sep 2025 05:27:54 +0000
Message-ID: <444225.patch.4006d2988c95@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225/commits/4006d2988c95c79f0246bbb6a72b04897a727765
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlglot tests require numpy and pandas, which were previously provided
transitively through duckdb. After duckdb update to 1.4.1, these became
optional dependencies and are no longer available to sqlglot tests.
---
 pkgs/development/python-modules/sqlglot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sqlglot/default.nix b/pkgs/development/python-modules/sqlglot/default.nix
index 5b6bb1ceec67..0499fd11382d 100644
--- a/pkgs/development/python-modules/sqlglot/default.nix
+++ b/pkgs/development/python-modules/sqlglot/default.nix
@@ -13,6 +13,8 @@
   # tests
   pytestCheckHook,
   duckdb,
+  numpy,
+  pandas,
 }:
 
 buildPythonPackage rec {
@@ -40,6 +42,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     duckdb
+    numpy
+    pandas
   ];
 
   pythonImportsCheck = [ "sqlglot" ];
