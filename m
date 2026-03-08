From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3.pkgs.tabulate: 0.9.0 -> 0.10.0
Date: Sun, 08 Mar 2026 17:53:31 +0000
Message-ID: <497973.patch.b5c90532637b@nixpkgs.nixlore.dev>
In-Reply-To: <497973@nixpkgs.nixlore.dev>
References: <497973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497973/commits/b5c90532637b5e53d7c4ed25fa3d59c11138574a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astanin/python-tabulate/compare/v0.9.0...v0.10.0
---
 pkgs/development/python-modules/tabulate/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tabulate/default.nix b/pkgs/development/python-modules/tabulate/default.nix
index 86969ce3223f..b0fb067b2215 100644
--- a/pkgs/development/python-modules/tabulate/default.nix
+++ b/pkgs/development/python-modules/tabulate/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "0.9.0";
+  version = "0.10.0";
   pname = "tabulate";
   pyproject = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "astanin";
     repo = "python-tabulate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GZRmmKWmAeQkDo56fc2kWZiUjfips1x1e11MoYwZLgU=";
+    hash = "sha256-JnwkABtIgPqANuv3lo8e8zr8m6a/qnxz4w1QvTVZFxg=";
   };
 
   nativeBuildInputs = [
@@ -34,11 +34,6 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.concatAttrValues finalAttrs.finalPackage.optional-dependencies;
 
-  # Tests against stdlib behavior which changed in https://github.com/python/cpython/pull/139070
-  disabledTests = [
-    "test_wrap_multiword_non_wide"
-  ];
-
   meta = {
     description = "Pretty-print tabular data";
     mainProgram = "tabulate";
