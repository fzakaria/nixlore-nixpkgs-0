From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] parquet-tools: modernize
Date: Sat, 25 Jul 2026 17:18:10 +0000
Message-ID: <545690.patch.79164d78d98b@nixpkgs.nixlore.dev>
In-Reply-To: <545690@nixpkgs.nixlore.dev>
References: <545690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545690/commits/79164d78d98ba2f68869354ce322f7cb16368a33
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parquet-tools/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/parquet-tools/package.nix b/pkgs/by-name/pa/parquet-tools/package.nix
index 86690ca5339e..02858563df0f 100644
--- a/pkgs/by-name/pa/parquet-tools/package.nix
+++ b/pkgs/by-name/pa/parquet-tools/package.nix
@@ -5,7 +5,7 @@
   addBinToPathHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "parquet-tools";
   version = "0.2.16";
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "ktrueda";
     repo = "parquet-tools";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-mV66R5ejfzH1IasmoyAWAH5vzrnLVVhOqKBMfWKIVY0=";
   };
 
@@ -30,11 +30,11 @@ python3Packages.buildPythonApplication rec {
     "thrift"
   ];
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     boto3
     colorama
     halo
@@ -67,9 +67,9 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "CLI tool for parquet files";
     homepage = "https://github.com/ktrueda/parquet-tools";
-    changelog = "https://github.com/ktrueda/parquet-tools/releases/tag/${version}";
+    changelog = "https://github.com/ktrueda/parquet-tools/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cpcloud ];
     mainProgram = "parquet-tools";
   };
-}
+})
