From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlit-tui: 1.4.0 -> 1.5.2
Date: Wed, 05 Aug 2026 22:17:32 +0000
Message-ID: <549693.patch.5a858cdf8dc0@nixpkgs.nixlore.dev>
In-Reply-To: <549693@nixpkgs.nixlore.dev>
References: <549693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549693/commits/5a858cdf8dc04cc1c7435996d052dca3787d379c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Maxteabag/sqlit/compare/v1.4.0...v1.5.2

Changelog: https://github.com/Maxteabag/sqlit/releases/tag/v1.5.2
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index f5b8514c7db4..bed45c06e47c 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -2,19 +2,21 @@
   fetchFromGitHub,
   lib,
   python3Packages,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlit-tui";
-  version = "1.4.0";
+  version = "1.5.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Maxteabag";
     repo = "sqlit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lcZe7EiN/wZllRO7KnXryoeGiUVBhSE4AYaRniZV6Cw=";
+    hash = "sha256-HFr4dZlquFrdj2R1EJ8vWEtQa4/GpRhArqvfDKvAEws=";
   };
 
   build-system = with python3Packages; [
@@ -27,7 +29,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     docker
     duckdb
     keyring
-    mariadb
     mysql-connector-python
     oracledb
     paramiko
@@ -40,15 +41,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     textual-fastdatatable
   ];
 
-  pythonRelaxDeps = [
-    "paramiko"
-  ];
-
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
     pytest-asyncio
     pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
+  ]);
 
   pythonImportsCheck = [ "sqlit" ];
 
