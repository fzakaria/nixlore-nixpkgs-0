From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.concurrent-log-handler: 0.9.29 -> 0.9.30
Date: Wed, 14 Oct 2026 19:48:19 +0000
Message-ID: <574120.patch.04ab4358f882@nixpkgs.nixlore.dev>
In-Reply-To: <574120@nixpkgs.nixlore.dev>
References: <574120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574120/commits/04ab4358f8826af2ccea8b90d1d0c36de6717755
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Preston-Landers/concurrent-log-handler/compare/0.9.29...0.9.30

Changelog: https://github.com/Preston-Landers/concurrent-log-handler/blob/0.9.30/CHANGELOG.md
---
 .../concurrent-log-handler/default.nix         | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/concurrent-log-handler/default.nix b/pkgs/development/python-modules/concurrent-log-handler/default.nix
index 18315cc61f85..58ed9aab6fda 100644
--- a/pkgs/development/python-modules/concurrent-log-handler/default.nix
+++ b/pkgs/development/python-modules/concurrent-log-handler/default.nix
@@ -1,20 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   portalocker,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "concurrent-log-handler";
-  version = "0.9.29";
+  version = "0.9.30";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "concurrent_log_handler";
-    inherit version;
-    hash = "sha256-vDenbT84TL9KmPaT69dwVD7cD0zVxqtrxw6eHX1YImU=";
+  src = fetchFromGitHub {
+    owner = "Preston-Landers";
+    repo = "concurrent-log-handler";
+    tag = finalAttrs.version;
+    hash = "sha256-n/G5+KXVCIio9yjhV/bl9a/mDI+r1YVzC04m3fyC0wQ=";
   };
 
   build-system = [ hatchling ];
@@ -26,9 +27,10 @@ buildPythonPackage rec {
   doCheck = false; # upstream has no tests
 
   meta = {
+    changelog = "https://github.com/Preston-Landers/concurrent-log-handler/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python logging handler that allows multiple processes to safely write to the same log file concurrently";
     homepage = "https://github.com/Preston-Landers/concurrent-log-handler";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.bbjubjub ];
   };
-}
+})
