From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dissect-evidence: 3.12 -> 3.13
Date: Mon, 22 Jun 2026 20:12:45 +0000
Message-ID: <534366.patch.19a238fe7048@nixpkgs.nixlore.dev>
In-Reply-To: <534366@nixpkgs.nixlore.dev>
References: <534366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534366/commits/19a238fe70487d5c4ffec2c610fdd92ac84d7a52
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect.evidence/compare/3.12...3.13

Changelog: https://github.com/fox-it/dissect.evidence/releases/tag/3.13
---
 .../python-modules/dissect-evidence/default.nix   | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-evidence/default.nix b/pkgs/development/python-modules/dissect-evidence/default.nix
index 253a991d42cc..fea4795c904e 100644
--- a/pkgs/development/python-modules/dissect-evidence/default.nix
+++ b/pkgs/development/python-modules/dissect-evidence/default.nix
@@ -6,20 +6,22 @@
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
+  pycryptodome,
   pytestCheckHook,
   pythonAtLeast,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "dissect-evidence";
-  version = "3.12";
+  version = "3.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.evidence";
     tag = finalAttrs.version;
-    hash = "sha256-kSM2fXaK3H6os/RexwOGg2d8UptoAlHnYK7FlMTg2bI=";
+    fetchLFS = true;
+    hash = "sha256-oix0CSsVqBM5udzePa/leabw5sOB8VfLFTB9e46sTD0=";
   };
 
   build-system = [
@@ -32,7 +34,14 @@ buildPythonPackage (finalAttrs: {
     dissect-util
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    full = [ pycryptodome ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = lib.optionals (pythonAtLeast "3.14") [
     # https://github.com/fox-it/dissect.evidence/issues/46
