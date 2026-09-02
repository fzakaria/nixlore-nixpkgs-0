From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: run checks in passthru
Date: Wed, 02 Sep 2026 15:49:12 +0000
Message-ID: <559192.patch.31813fff895e@nixpkgs.nixlore.dev>
In-Reply-To: <559192@nixpkgs.nixlore.dev>
References: <559192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559192/commits/31813fff895e505803de0b01463d368f210a6264
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 59184381e8e7..59008b6f049a 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -65,6 +65,7 @@
   xvfb,
 
   # passthru.tests
+  qtile,
   nixosTests,
 }:
 
@@ -152,6 +153,8 @@ buildPythonPackage (finalAttrs: {
     librsvg
   ];
 
+  doCheck = false; # The test suite is slow and tends to flaky in hydra jobs
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
@@ -202,7 +205,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   passthru = {
-    tests.qtile = nixosTests.qtile;
+    tests = {
+      nixosTestSession = nixosTests.qtile;
+      # overridePythonAttrs is not available in finalAttrs.finalPackage
+      withCheck = qtile.overridePythonAttrs (_: {
+        doCheck = true;
+      });
+    };
     providedSessions = [ "qtile" ];
   };
 
