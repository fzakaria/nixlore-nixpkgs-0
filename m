From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.readability-lxml: 0.8.4.1 -> 0.9
Date: Tue, 18 Aug 2026 19:12:32 +0000
Message-ID: <554025.patch.a988fed0046d@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/a988fed0046dab8973c15cd74bc650da2da74642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/buriy/python-readability/releases/tag/0.9
---
 .../python-modules/readability-lxml/default.nix    | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
index 30453064016a..1b8a376ffc01 100644
--- a/pkgs/development/python-modules/readability-lxml/default.nix
+++ b/pkgs/development/python-modules/readability-lxml/default.nix
@@ -13,23 +13,24 @@
 
 buildPythonPackage rec {
   pname = "readability-lxml";
-  version = "0.8.4.1";
+  version = "0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buriy";
     repo = "python-readability";
-    rev = "${version}";
-    hash = "sha256-tL0OnvCrbrpBvcy+6RJ+u/BDdra+MnVT51DSAeYxJbc=";
+    tag = "${version}";
+    hash = "sha256-N7f4PYwuTP5MSRw3xXm3lopZfKe6UHkSOJbUMeL5VBU=";
   };
 
-  build-system = [ poetry-core ];
-
   pythonRelaxDeps = [
     "chardet"
+    "cssselect"
     "lxml"
   ];
 
+  build-system = [ poetry-core ];
+
   dependencies = [
     chardet
     cssselect
@@ -42,9 +43,12 @@ buildPythonPackage rec {
     timeout-decorator
   ];
 
+  pythonImportsCheck = [ "readability" ];
+
   meta = {
     description = "Fast python port of arc90's readability tool";
     homepage = "https://github.com/buriy/python-readability";
+    changelog = "https://github.com/buriy/python-readability/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ siraben ];
   };
