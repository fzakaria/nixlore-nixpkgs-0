From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.odfdo: 3.22.10 -> 3.27.1
Date: Sat, 17 Oct 2026 00:18:36 +0000
Message-ID: <575048.patch.4ff2e3482133@nixpkgs.nixlore.dev>
In-Reply-To: <575048@nixpkgs.nixlore.dev>
References: <575048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575048/commits/4ff2e34821335a4adba9faad65501ae5700f3298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdum/odfdo/compare/v3.22.10...v3.27.1

Changelog: https://github.com/jdum/odfdo/blob/v3.27.1/CHANGES.md
---
 pkgs/development/python-modules/odfdo/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/odfdo/default.nix b/pkgs/development/python-modules/odfdo/default.nix
index 292a0dbf23db..cca8a4b078e8 100644
--- a/pkgs/development/python-modules/odfdo/default.nix
+++ b/pkgs/development/python-modules/odfdo/default.nix
@@ -5,23 +5,27 @@
   pytestCheckHook,
   lxml,
   pillow,
+  typing-extensions,
   uv-build,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odfdo";
-  version = "3.22.10";
+  version = "3.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odfdo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H/aJhWqkQGtG7bppM1AxWo/GBGYR6qAF7d/nxrby30M=";
+    hash = "sha256-vlIYTLMmRMusdgo10qM/fEJL/3lm5fqwjArIhSQOzQ4=";
   };
 
   build-system = [ uv-build ];
 
-  dependencies = [ lxml ];
+  dependencies = [
+    lxml
+    typing-extensions
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -29,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
+    changelog = "https://github.com/jdum/odfdo/blob/${finalAttrs.src.tag}/CHANGES.md";
     description = "OpenDocument Format (ODF, ISO/IEC 26300) library for Python";
     homepage = "https://github.com/jdum/odfdo";
     license = lib.licenses.asl20;
