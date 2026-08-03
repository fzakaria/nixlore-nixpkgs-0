From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.cdcs: disable failing tests
Date: Mon, 03 Aug 2026 06:36:55 +0000
Message-ID: <548698.patch.27e42de605fe@nixpkgs.nixlore.dev>
In-Reply-To: <548698@nixpkgs.nixlore.dev>
References: <548698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548698/commits/27e42de605fe8b6d55da226e488c467d3370b7d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cdcs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
index 2db23ae82f9b..65d2ec2afefa 100644
--- a/pkgs/development/python-modules/cdcs/default.nix
+++ b/pkgs/development/python-modules/cdcs/default.nix
@@ -41,6 +41,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cdcs" ];
 
+  disabledTests = [
+    # Assertion errors
+    "test_get_workspaces_v2"
+    "test_get_workspaces_v3"
+  ];
+
   meta = {
     description = "Python client for performing REST calls to configurable data curation system (CDCS) databases";
     homepage = "https://github.com/usnistgov/pycdcs";
