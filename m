From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dask-awkward: 2025.9.0 -> 2026.2.0
Date: Sun, 22 Feb 2026 09:21:34 +0000
Message-ID: <492980.patch.4c2f3bd9b98d@nixpkgs.nixlore.dev>
In-Reply-To: <492980@nixpkgs.nixlore.dev>
References: <492980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492980/commits/4c2f3bd9b98d0d58c239342f3cdc6642f2091090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask-contrib/dask-awkward/compare/2025.9.0...2026.2.0

Changelog: https://github.com/dask-contrib/dask-awkward/releases/tag/2026.2.0
---
 .../python-modules/dask-awkward/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index 15accd1fb914..f7b6c0295c04 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -24,16 +24,16 @@
   uproot,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dask-awkward";
-  version = "2025.9.0";
+  version = "2026.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
     repo = "dask-awkward";
-    tag = version;
-    hash = "sha256-7z9SkkE4WqULW0m7lk+oohq1uwSO7XLcrnh6U7wqTgo=";
+    tag = finalAttrs.version;
+    hash = "sha256-iAecPdLbg1UhHn5rZEMYbeQGSpxYWkEFjq/mxzazG3E=";
   };
 
   build-system = [
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     pytestCheckHook
     uproot
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "dask_awkward" ];
 
@@ -85,11 +85,11 @@ buildPythonPackage rec {
   meta = {
     description = "Native Dask collection for awkward arrays, and the library to use it";
     homepage = "https://github.com/dask-contrib/dask-awkward";
-    changelog = "https://github.com/dask-contrib/dask-awkward/releases/tag/${src.tag}";
+    changelog = "https://github.com/dask-contrib/dask-awkward/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
     # dask-awkward is incompatible with recent dask versions.
     # See https://github.com/dask-contrib/dask-awkward/pull/582 for context.
     broken = lib.versionAtLeast dask.version "2025.4.0";
   };
-}
+})
