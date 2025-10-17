From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gvm-tools: modernize
Date: Fri, 17 Oct 2025 12:35:46 +0000
Message-ID: <452913.patch.6a0344bb8227@nixpkgs.nixlore.dev>
In-Reply-To: <452913@nixpkgs.nixlore.dev>
References: <452913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452913/commits/6a0344bb822785e7175621d8469210d8139cbd76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gvm-tools/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gvm-tools/default.nix b/pkgs/development/python-modules/gvm-tools/default.nix
index 24bf74411a47..9d91d6b518c0 100644
--- a/pkgs/development/python-modules/gvm-tools/default.nix
+++ b/pkgs/development/python-modules/gvm-tools/default.nix
@@ -5,8 +5,6 @@
   poetry-core,
   pytestCheckHook,
   python-gvm,
-  pythonAtLeast,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -14,8 +12,6 @@ buildPythonPackage rec {
   version = "25.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-tools";
@@ -34,8 +30,8 @@ buildPythonPackage rec {
   disabledTests = [
     # Don't test sending
     "SendTargetTestCase"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.10") [ "HelpFormattingParserTestCase" ];
+    "HelpFormattingParserTestCase"
+  ];
 
   pythonImportsCheck = [ "gvmtools" ];
 
@@ -43,7 +39,7 @@ buildPythonPackage rec {
     description = "Collection of APIs that help with remote controlling a Greenbone Security Manager";
     homepage = "https://github.com/greenbone/gvm-tools";
     changelog = "https://github.com/greenbone/gvm-tools/releases/tag/${src.tag}";
-    license = with licenses; [ gpl3Plus ];
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fab ];
   };
 }
