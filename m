From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multidict: 6.6.4 -> 6.7.0
Date: Sun, 12 Oct 2025 05:02:01 +0000
Message-ID: <451232.patch.a2e8a03430a7@nixpkgs.nixlore.dev>
In-Reply-To: <451232@nixpkgs.nixlore.dev>
References: <451232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451232/commits/a2e8a03430a7ec92555aa61716e243ad00fa49bd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/multidict/compare/v6.6.4...v6.7.0

Changelog: https://github.com/aio-libs/multidict/blob/v6.7.0/CHANGES.rst
---
 .../python-modules/multidict/default.nix       | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/multidict/default.nix b/pkgs/development/python-modules/multidict/default.nix
index a35bbdbee805..286c7395781e 100644
--- a/pkgs/development/python-modules/multidict/default.nix
+++ b/pkgs/development/python-modules/multidict/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "multidict";
-  version = "6.6.4";
+  version = "6.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "multidict";
     tag = "v${version}";
-    hash = "sha256-Ewxwz+0Y8pXJpHobLxrV7cuA9fsAaawWmW9XoEg7dxU=";
+    hash = "sha256-NEiUXHwY7bas7+Ddf9hdR6m/N+wbRG/NguoMROIWjeU=";
   };
 
   postPatch = ''
@@ -37,11 +37,9 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  env =
-    { }
-    // lib.optionalAttrs stdenv.cc.isClang {
-      NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
-    };
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
 
   nativeCheckInputs = [
     objgraph
@@ -58,11 +56,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "multidict" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/aio-libs/multidict/blob/${src.tag}/CHANGES.rst";
     description = "Multidict implementation";
     homepage = "https://github.com/aio-libs/multidict/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
