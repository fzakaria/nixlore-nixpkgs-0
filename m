From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopnsense: 1.1.9 -> 1.2.0
Date: Sat, 10 Oct 2026 11:29:46 +0000
Message-ID: <572456.patch.b030c869e925@nixpkgs.nixlore.dev>
In-Reply-To: <572456@nixpkgs.nixlore.dev>
References: <572456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572456/commits/b030c869e92592d38a5332e017a7b1680c168f55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Snuffy2/aiopnsense/releases/tag/v1.2.0
---
 pkgs/development/python-modules/aiopnsense/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopnsense/default.nix b/pkgs/development/python-modules/aiopnsense/default.nix
index 1737298a1f62..afe0a1b09fe1 100644
--- a/pkgs/development/python-modules/aiopnsense/default.nix
+++ b/pkgs/development/python-modules/aiopnsense/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopnsense";
-  version = "1.1.9";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Snuffy2";
     repo = "aiopnsense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pcAW/4XOVrvCcZbUa3MuxZ/amCHkvBud3zUSgeybNk4=";
+    hash = "sha256-jlMweMB7v2lg5WWrh099MtRIHOkoGAUvR8tC3xOQqgs=";
   };
 
   build-system = [ setuptools ];
@@ -45,6 +45,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aiopnsense" ];
 
+  disabledTestPaths = [
+    # Tests dependabot
+    "tests/test_dependabot_auto_merge.py"
+  ];
+
   meta = {
     description = "Async Python client library for OPNsense";
     homepage = "https://github.com/Snuffy2/aiopnsense";
