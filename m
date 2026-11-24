From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mhcgnomes: 3.70.3 -> 3.103.2
Date: Tue, 24 Nov 2026 09:51:51 +0000
Message-ID: <592509.patch.c36b0fdf9ba3@nixpkgs.nixlore.dev>
In-Reply-To: <592509@nixpkgs.nixlore.dev>
References: <592509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592509/commits/c36b0fdf9ba371263587af8a919d7a1575403556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pirl-unc/mhcgnomes/compare/v3.70.3...v3.103.2

Assisted-by: Claude Code (claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/python-modules/mhcgnomes/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mhcgnomes/default.nix b/pkgs/development/python-modules/mhcgnomes/default.nix
index 526ab0b4cd88..f5db56c834df 100644
--- a/pkgs/development/python-modules/mhcgnomes/default.nix
+++ b/pkgs/development/python-modules/mhcgnomes/default.nix
@@ -7,9 +7,9 @@
   setuptools,
 
   # dependencies
+  argcomplete,
   pandas,
   pyyaml,
-  numpy,
 
   # tests
   pytestCheckHook,
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcgnomes";
-  version = "3.70.3";
+  version = "3.103.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pirl-unc";
     repo = "mhcgnomes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fVa5U8qf0SprLhS8YacYZ05kkOk1KCaVRY0dlB3h9S0=";
+    hash = "sha256-WIJamKG+VToqIl4Rx5kOYSC7GXkCDY829/ywc1GXLKE=";
   };
 
   build-system = [
@@ -32,9 +32,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    argcomplete
     pandas
     pyyaml
-    numpy
   ];
 
   pythonImportsCheck = [ "mhcgnomes" ];
@@ -48,5 +48,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/pirl-unc/mhcgnomes";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
+    mainProgram = "mhcgnomes";
   };
 })
