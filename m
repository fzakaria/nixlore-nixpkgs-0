From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.stevedore: 5.9.0 -> 5.9.1
Date: Thu, 03 Sep 2026 03:22:09 +0000
Message-ID: <559362.patch.c7b59c8e58ec@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/c7b59c8e58ec99accd7d8d9ca2db4270e722c501
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stevedore/default.nix |  4 ++--
 pkgs/development/python-modules/stevedore/tests.nix   | 10 ++--------
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
index 389fdf579ce7..ffec2927429b 100644
--- a/pkgs/development/python-modules/stevedore/default.nix
+++ b/pkgs/development/python-modules/stevedore/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "stevedore";
-  version = "5.9.0";
+  version = "5.9.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q70K96OKi7sdat6i41sXYJzwBOqsMj6IqNiWNkDdKzw=";
+    hash = "sha256-6XomZ5I+/akm6HE/3mpzYW32ghCjy8bwK0iWe2dv2L8=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/stevedore/tests.nix b/pkgs/development/python-modules/stevedore/tests.nix
index 48c8a2bf0fc3..24cffadc140c 100644
--- a/pkgs/development/python-modules/stevedore/tests.nix
+++ b/pkgs/development/python-modules/stevedore/tests.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   sphinx,
-  stestr,
+  stestrCheckHook,
   stevedore,
 }:
 
@@ -15,13 +15,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     sphinx
-    stestr
+    stestrCheckHook
     stevedore
   ];
-
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
 }
