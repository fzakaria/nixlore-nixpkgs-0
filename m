From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] python3Packages.python-jenkins: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:10 +0000
Message-ID: <549305.patch.47cf807150ed@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/47cf807150ed35496793e0ae6fdeb04c76664e39
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-jenkins/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 98ab8be23a52..b56825148003 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -11,7 +11,7 @@
   testscenarios,
   requests,
   requests-mock,
-  stestr,
+  stestrCheckHook,
   multiprocess,
 }:
 
@@ -47,14 +47,11 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    stestr
+    stestrCheckHook
     testscenarios
     requests-mock
     multiprocess
   ];
-  checkPhase = ''
-    stestr run
-  '';
 
   meta = {
     description = "Python bindings for the remote Jenkins API";
