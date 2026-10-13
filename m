From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idna: 3.18 -> 3.20
Date: Tue, 13 Oct 2026 16:46:59 +0000
Message-ID: <573659.patch.306c83963d92@nixpkgs.nixlore.dev>
In-Reply-To: <573659@nixpkgs.nixlore.dev>
References: <573659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573659/commits/306c83963d92afee2fb9167f8f25879037e54f2e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kjd/idna/compare/v3.18...v3.20

Changelog: https://github.com/kjd/idna/blob/v3.20/HISTORY.md
---
 .../python-modules/idna/default.nix           | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index a8bda9b6f28f..6f665a2b3a67 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -3,26 +3,39 @@
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
+  hypothesis,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "idna";
-  version = "3.18";
+  version = "3.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kjd";
     repo = "idna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9nLy/9PNuLSQJsf4Jes0uN695+LGjz2LXlfiZxxvGV4=";
+    hash = "sha256-RLwFtWOxsf0s1DI5sdwYY/DuXbhyADqAbp0arREIc30=";
   };
 
   build-system = [ flit-core ];
 
   pythonImportsCheck = [ "idna" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ];
+
+  # infinite recursion via hypothesis
+  doCheck = false;
+
+  passthru.tests = {
+    pytest = finalAttrs.finalPackage.overrideAttrs {
+      doInstallCheck = true;
+    };
+  };
 
   meta = {
     homepage = "https://github.com/kjd/idna/";
