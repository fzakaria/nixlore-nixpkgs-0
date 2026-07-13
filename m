From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.jsonpath-ng: 1.7.0 -> 1.8.0
Date: Mon, 13 Jul 2026 09:37:37 +0000
Message-ID: <541370.patch.c7bf188dd11e@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/c7bf188dd11e87e92b30c016403f6b63f6c098d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/h2non/jsonpath-ng/blob/v1.8.0/History.md
---
 .../development/python-modules/jsonpath-ng/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index ecb4e0ba9df3..d826559764f4 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hypothesis,
   ply,
   pytestCheckHook,
   setuptools,
@@ -9,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "jsonpath-ng";
-  version = "1.7.0";
+  version = "1.8.0";
   format = "setuptools";
   # TODO: typo; change to pyproject = true;
   pypropject = true;
@@ -18,14 +19,17 @@ buildPythonPackage rec {
     owner = "h2non";
     repo = "jsonpath-ng";
     tag = "v${version}";
-    hash = "sha256-sfIqEc5SsNQYxK+Ur00fFdVoC0ysOkHrx4Cq/3SpGHw=";
+    hash = "sha256-soCSMOHJpAM/tOaydvv8tGS/VewtSMBteDNipSPttI0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ ply ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "jsonpath_ng" ];
 
