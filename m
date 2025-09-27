From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.rich-toolkit: 0.14.9 -> 0.15.1
Date: Sat, 27 Sep 2025 18:17:28 +0000
Message-ID: <446720.patch.6aedeec9ec47@nixpkgs.nixlore.dev>
In-Reply-To: <446720@nixpkgs.nixlore.dev>
References: <446720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446720/commits/6aedeec9ec478c40b551f8ba87d7a50333e6cc5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick91/rich-toolkit/compare/0.14.9...0.15.1

Changelog: https://github.com/patrick91/rich-toolkit/releases/tag/0.15.1
---
 .../python-modules/rich-toolkit/default.nix      | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/rich-toolkit/default.nix b/pkgs/development/python-modules/rich-toolkit/default.nix
index f80020bdd9a9..c5792e35d017 100644
--- a/pkgs/development/python-modules/rich-toolkit/default.nix
+++ b/pkgs/development/python-modules/rich-toolkit/default.nix
@@ -18,19 +18,17 @@
 
 buildPythonPackage rec {
   pname = "rich-toolkit";
-  version = "0.14.9";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick91";
     repo = "rich-toolkit";
-    tag = "v${version}";
-    hash = "sha256-bX6HqUwFkXXc2Z1LF6BSVBEOl2UUJE9pCBKsfOxUoc0=";
+    tag = version;
+    hash = "sha256-NcdABfbqE+VzE6bptBO98Cf7jetlfVqa/LB5Chg/P8Y=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     click
@@ -43,14 +41,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "rich_toolkit"
-  ];
+  pythonImportsCheck = [ "rich_toolkit" ];
 
   meta = {
     changelog = "https://github.com/patrick91/rich-toolkit/releases/tag/${src.tag}";
     description = "Rich toolkit for building command-line applications";
-    homepage = "https://pypi.org/project/rich-toolkit";
+    homepage = "https://github.com/patrick91/rich-toolkit/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
