From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mutmut: 3.2.0 -> 3.8.0
Date: Thu, 08 Oct 2026 11:54:07 +0000
Message-ID: <571695.patch.299762df7eca@nixpkgs.nixlore.dev>
In-Reply-To: <571695@nixpkgs.nixlore.dev>
References: <571695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571695/commits/299762df7ecac5df5297079623a682806565f431
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/mu/mutmut/package.nix | 35 +++++++++++++++---------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index cde407251bf3..e3380ba03397 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -1,50 +1,49 @@
 {
   lib,
   fetchFromGitHub,
-  nix-update-script,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mutmut";
-  version = "3.2.0";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "mutmut";
     owner = "boxed";
     tag = finalAttrs.version;
-    hash = "sha256-+e2FmfpGtK401IW8LNqeHk0v8Hh5rF3LbZJkSOJ3yPY=";
+    hash = "sha256-uPNPnGbCwPIlKjdvNUbClhkdKVoi2gSNBoP4xcb1AeI=";
   };
 
   postPatch = ''
-    substituteInPlace requirements.txt --replace-fail 'junit-xml==1.8' 'junit-xml==1.9'
+    substituteInPlace pyproject.toml --replace-fail \
+      'uv_build>=0.12.3,<1' 'uv_build'
   '';
 
-  doCheck = false;
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    click
-    parso
-    junit-xml
-    setproctitle
-    textual
+  build-system = [ python3Packages.uv-build ];
+
+  dependencies = [
+    python3Packages.click
+    python3Packages.parso
+    python3Packages.junit-xml
+    python3Packages.setproctitle
+    python3Packages.textual
+    python3Packages.coverage
+    python3Packages.libcst
+    python3Packages.pytest
   ];
 
   pythonImportsCheck = [ "mutmut" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Mutation testing system for Python, with a strong focus on ease of use";
     mainProgram = "mutmut";
     homepage = "https://github.com/boxed/mutmut";
     changelog = "https://github.com/boxed/mutmut/blob/${finalAttrs.version}/HISTORY.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      l0b0
+    maintainers = [
+      lib.maintainers.l0b0
     ];
   };
 })
