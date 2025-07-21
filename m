From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.pytest-fixture-config: run tests
Date: Mon, 21 Jul 2025 19:20:14 +0000
Message-ID: <427223.patch.24da9d76be6d@nixpkgs.nixlore.dev>
In-Reply-To: <427223@nixpkgs.nixlore.dev>
References: <427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427223/commits/24da9d76be6d7c1c51b252ebf4b4882234cff676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-fixture-config/default.nix  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-fixture-config/default.nix b/pkgs/development/python-modules/pytest-fixture-config/default.nix
index b00643e7749a..c39764c6cfe2 100644
--- a/pkgs/development/python-modules/pytest-fixture-config/default.nix
+++ b/pkgs/development/python-modules/pytest-fixture-config/default.nix
@@ -3,8 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  setuptools-git,
   pytest,
+  pytestCheckHook,
+  six,
 }:
 
 buildPythonPackage rec {
@@ -23,14 +24,16 @@ buildPythonPackage rec {
     cd pytest-fixture-config
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    setuptools-git
   ];
 
   buildInputs = [ pytest ];
 
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    six
+  ];
 
   meta = with lib; {
     changelog = "https://github.com/man-group/pytest-plugins/blob/${src.tag}/CHANGES.md";
