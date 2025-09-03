From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duden: 0.19.1 -> 0.19.2
Date: Wed, 03 Sep 2025 17:49:28 +0000
Message-ID: <439927.patch.d205a6e3d7f1@nixpkgs.nixlore.dev>
In-Reply-To: <439927@nixpkgs.nixlore.dev>
References: <439927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439927/commits/d205a6e3d7f10fd74575deeac2e96e8c4784727b
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../python-modules/duden/default.nix            | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/duden/default.nix b/pkgs/development/python-modules/duden/default.nix
index dc47ee1e976e..dc92a43f152d 100644
--- a/pkgs/development/python-modules/duden/default.nix
+++ b/pkgs/development/python-modules/duden/default.nix
@@ -9,24 +9,25 @@
   pyyaml,
   requests,
   setuptools,
+  pytestCheckHook,
 }:
 
 let
   finalAttrs = {
     pname = "duden";
-    version = "0.19.1";
+    version = "0.19.2";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "radomirbosak";
       repo = "duden";
-      rev = finalAttrs.version;
-      hash = "sha256-c6IItrjFVbsdYg3sDrExcxv7aRcKhd/M5hiZD+wBZ2Y=";
+      tag = finalAttrs.version;
+      hash = "sha256-wjFIlwd4qG6aG9w0VPus6BGqghwIlPC6a8m0eagvIYM=";
     };
 
-    nativeBuildInputs = [ poetry-core ];
+    build-system = [ poetry-core ];
 
-    propagatedBuildInputs = [
+    dependencies = [
       beautifulsoup4
       crayons
       pyxdg
@@ -35,6 +36,12 @@ let
       setuptools
     ];
 
+    nativeCheckInputs = [ pytestCheckHook ];
+
+    disabledTestPaths = [
+      "tests/test_online_attributes.py"
+    ];
+
     pythonImportsCheck = [ "duden" ];
 
     meta = {
