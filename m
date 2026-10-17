From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fumis: 0.4.1 -> 0.4.2
Date: Sat, 17 Oct 2026 21:24:31 +0000
Message-ID: <575402.patch.206a48aea3c3@nixpkgs.nixlore.dev>
In-Reply-To: <575402@nixpkgs.nixlore.dev>
References: <575402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575402/commits/206a48aea3c38772a927a19c917d69a26e66558c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-fumis/compare/v0.4.1...v0.4.2

Changelog: https://github.com/frenck/python-fumis/releases/tag/v0.4.2
---
 pkgs/development/python-modules/fumis/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fumis/default.nix b/pkgs/development/python-modules/fumis/default.nix
index e28fb57c8f3a..794cf4c747d4 100644
--- a/pkgs/development/python-modules/fumis/default.nix
+++ b/pkgs/development/python-modules/fumis/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fumis";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-fumis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xW7X6SLVFH8nCRUmABp0Rk+UWM15ODknGsCkCtMYOGs=";
+    hash = "sha256-coD95rnX6zs4gDqfa/FcO/bM6NjrrZ/nluidhedDGfg=";
   };
 
   postPatch = ''
@@ -66,11 +66,6 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  disabledTests = [
-    # https://github.com/frenck/python-fumis/issues/807
-    "test_cli_structure"
-  ];
-
   pythonImportsCheck = [ "fumis" ];
 
   meta = {
