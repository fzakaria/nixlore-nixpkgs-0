From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python313Packages.cwl-upgrader: modernize
Date: Sun, 14 Dec 2025 03:02:07 +0000
Message-ID: <470595.patch.989761275924@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/989761275924946b87fc94d4f7078083cff9eac4
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cwl-upgrader/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cwl-upgrader/default.nix b/pkgs/development/python-modules/cwl-upgrader/default.nix
index f875759cda55..6dccb78314b6 100644
--- a/pkgs/development/python-modules/cwl-upgrader/default.nix
+++ b/pkgs/development/python-modules/cwl-upgrader/default.nix
@@ -5,7 +5,6 @@
   mypy-extensions,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
   ruamel-yaml,
   schema-salad,
   setuptools,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwl-upgrader";
@@ -48,10 +45,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to upgrade CWL syntax to a newer version";
-    mainProgram = "cwl-upgrader";
     homepage = "https://github.com/common-workflow-language/cwl-upgrader";
-    changelog = "https://github.com/common-workflow-language/cwl-upgrader/releases/tag/v${version}";
+    changelog = "https://github.com/common-workflow-language/cwl-upgrader/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "cwl-upgrader";
   };
 }
