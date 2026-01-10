From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-fastdatatable: 0.12.0 -> 0.14.0
Date: Sat, 10 Jan 2026 22:15:04 +0000
Message-ID: <478837.patch.06e55ffc7418@nixpkgs.nixlore.dev>
In-Reply-To: <478837@nixpkgs.nixlore.dev>
References: <478837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478837/commits/06e55ffc74181d8be640a1fb2836f5e688863560
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-fastdatatable/default.nix             | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/textual-fastdatatable/default.nix b/pkgs/development/python-modules/textual-fastdatatable/default.nix
index 98064b9bfce1..d97f7d3730f4 100644
--- a/pkgs/development/python-modules/textual-fastdatatable/default.nix
+++ b/pkgs/development/python-modules/textual-fastdatatable/default.nix
@@ -2,7 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
+  pandas,
   pyarrow,
   pytz,
   textual,
@@ -15,19 +16,20 @@
 
 buildPythonPackage rec {
   pname = "textual-fastdatatable";
-  version = "0.12.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "textual-fastdatatable";
     tag = "v${version}";
-    hash = "sha256-aQduVFHsdAMwjJzFPqOGB5Ec16YZ9YOYnEK6Ilf96xM=";
+    hash = "sha256-gm1h+r8rZO1/9sXoNwqVuBbv7CpZm2a3YAMHRHGg5uo=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
+    pandas
     pyarrow
     pytz
     textual
@@ -46,6 +48,11 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  pythonRelaxDeps = [
+    "numpy"
+    "pyarrow"
+  ];
+
   pythonImportsCheck = [ "textual_fastdatatable" ];
 
   disabledTestPaths = [
