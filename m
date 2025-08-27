From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textstat: fix missing cmudict
Date: Wed, 27 Aug 2025 19:32:30 +0000
Message-ID: <437634.patch.2955e10d10c4@nixpkgs.nixlore.dev>
In-Reply-To: <437634@nixpkgs.nixlore.dev>
References: <437634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437634/commits/2955e10d10c45776d5ffa5b6ce5408241c946374
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textstat/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textstat/default.nix b/pkgs/development/python-modules/textstat/default.nix
index c0d3ef77cc89..d124c09f7d09 100644
--- a/pkgs/development/python-modules/textstat/default.nix
+++ b/pkgs/development/python-modules/textstat/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  cmudict,
   setuptools,
   pyphen,
   pytestCheckHook,
@@ -31,6 +32,7 @@ buildPythonPackage rec {
   dependencies = [
     setuptools
     pyphen
+    cmudict
   ];
 
   pythonImportsCheck = [
@@ -38,7 +40,7 @@ buildPythonPackage rec {
   ];
 
   enabledTestPaths = [
-    "test.py"
+    "tests/"
   ];
 
   meta = {
