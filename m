From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ratarmountcore: cleanup
Date: Thu, 06 Nov 2025 19:57:50 +0000
Message-ID: <459245.patch.0dbd193a7e80@nixpkgs.nixlore.dev>
In-Reply-To: <459245@nixpkgs.nixlore.dev>
References: <459245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459245/commits/0dbd193a7e80ab81ddedc98c6c7642bc07c80410
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmountcore/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index c0d4e5c06dc0..307ee52524ae 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -8,7 +8,6 @@
   libarchive-c,
   pytestCheckHook,
   python-xz,
-  pythonOlder,
   writableTmpDirAsHomeHook,
   rapidgzip,
   rarfile,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "1.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mxmlnkn";
     repo = "ratarmount";
@@ -82,11 +79,11 @@ buildPythonPackage rec {
     "test_URL"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library for accessing archives by way of indexing";
     homepage = "https://github.com/mxmlnkn/ratarmount/tree/master/core";
     changelog = "https://github.com/mxmlnkn/ratarmount/blob/core-${src.tag}/core/CHANGELOG.md";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mxmlnkn ];
   };
 }
