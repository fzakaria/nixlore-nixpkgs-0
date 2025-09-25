From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: pin textual to 5.3.0 to fix runtime
Date: Thu, 25 Sep 2025 15:46:10 +0000
Message-ID: <446069.patch.72ddf55b43c0@nixpkgs.nixlore.dev>
In-Reply-To: <446069@nixpkgs.nixlore.dev>
References: <446069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446069/commits/72ddf55b43c059b997efb26e05507a343ec45106
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 29 +++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 8ac65c4b9b5c..e763306485a0 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -10,7 +10,27 @@
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
 }:
-python3Packages.buildPythonApplication rec {
+let
+  # Using textual 5.3.0 to avoid error at runtime
+  # https://github.com/tconbeer/harlequin/issues/841
+  python = python3Packages.python.override {
+    self = python3Packages.python;
+    packageOverrides = self: super: {
+      textual = super.textual.overridePythonAttrs (old: rec {
+        version = "5.3.0";
+
+        src = fetchFromGitHub {
+          owner = "Textualize";
+          repo = "textual";
+          tag = "v${version}";
+          hash = "sha256-J7Sb4nv9wOl1JnR6Ky4XS9HZHABKtNKPB3uYfC/UGO4=";
+        };
+      });
+    };
+  };
+  pythonPackages = python.pkgs;
+in
+pythonPackages.buildPythonApplication rec {
   pname = "harlequin";
   version = "2.1.2";
   pyproject = true;
@@ -28,14 +48,15 @@ python3Packages.buildPythonApplication rec {
     "textual"
     "tree-sitter"
     "tree-sitter-sql"
+    "rich-click"
   ];
 
-  build-system = with python3Packages; [ poetry-core ];
+  build-system = with pythonPackages; [ poetry-core ];
 
   nativeBuildInputs = [ glibcLocales ];
 
   dependencies =
-    with python3Packages;
+    with pythonPackages;
     [
       click
       duckdb
@@ -67,7 +88,7 @@ python3Packages.buildPythonApplication rec {
     updateScript = nix-update-script { };
   };
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with pythonPackages; [
     pytest-asyncio
     pytestCheckHook
     versionCheckHook
