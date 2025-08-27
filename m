From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stix2-patterns: mark broken
Date: Wed, 27 Aug 2025 20:25:26 +0000
Message-ID: <437657.patch.75d291325e73@nixpkgs.nixlore.dev>
In-Reply-To: <437657@nixpkgs.nixlore.dev>
References: <437657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437657/commits/75d291325e739dbd7998636ac57ab6efcae311b6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stix2-patterns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stix2-patterns/default.nix b/pkgs/development/python-modules/stix2-patterns/default.nix
index e80cb12df7a3..7daafa73233b 100644
--- a/pkgs/development/python-modules/stix2-patterns/default.nix
+++ b/pkgs/development/python-modules/stix2-patterns/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  antlr4_9,
   antlr4-python3-runtime,
   buildPythonPackage,
   fetchFromGitHub,
@@ -27,7 +26,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    (antlr4-python3-runtime.override { antlr4 = antlr4_9; })
+    antlr4-python3-runtime
     six
   ];
 
@@ -36,6 +35,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "stix2patterns" ];
 
   meta = with lib; {
+    broken = lib.versionAtLeast antlr4-python3-runtime.version "4.10";
     description = "Validate patterns used to express cyber observable content in STIX Indicators";
     mainProgram = "validate-patterns";
     homepage = "https://github.com/oasis-open/cti-pattern-validator";
