From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.sqliteschema: modernize build
Date: Mon, 02 Nov 2026 22:06:58 +0000
Message-ID: <582430.patch.635bef60265f@nixpkgs.nixlore.dev>
In-Reply-To: <582430@nixpkgs.nixlore.dev>
References: <582430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582430/commits/635bef60265f28c76c551d4408698f2e44dacdac
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqliteschema/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
index aa985a8fe238..6cc3f851a95f 100644
--- a/pkgs/development/python-modules/sqliteschema/default.nix
+++ b/pkgs/development/python-modules/sqliteschema/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sqliteschema";
   version = "2.0.1";
   pyproject = true;
@@ -20,16 +20,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "sqliteschema";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZGDzGfj78v8o0GvAHcP26JiJCOWPaIr2h1Lqzh5AuSg=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     mbstrdecoder
     tabledata
     typepy
@@ -57,4 +57,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ henrirosten ];
   };
-}
+})
