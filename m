From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: run checks in passthru
Date: Sun, 20 Sep 2026 16:50:04 +0000
Message-ID: <565288.patch.66f587b4e5a0@nixpkgs.nixlore.dev>
In-Reply-To: <565288@nixpkgs.nixlore.dev>
References: <565288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565288/commits/66f587b4e5a005ec295903d51d370813a6178b71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31813fff895e505803de0b01463d368f210a6264)
---
 pkgs/development/python-modules/qtile/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index aa4f2776b5a9..810d15edb074 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -65,6 +65,7 @@
   xvfb,
 
   # passthru.tests
+  qtile,
   nixosTests,
 }:
 
@@ -145,6 +146,8 @@ buildPythonPackage (finalAttrs: {
     librsvg
   ];
 
+  doCheck = false; # The test suite is slow and tends to flaky in hydra jobs
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
@@ -195,7 +198,13 @@ buildPythonPackage (finalAttrs: {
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
 
