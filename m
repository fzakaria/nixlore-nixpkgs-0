From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyproj: 3.7.2 -> 3.8.0
Date: Tue, 15 Sep 2026 16:17:49 +0000
Message-ID: <563627.patch.8c860873785b@nixpkgs.nixlore.dev>
In-Reply-To: <563627@nixpkgs.nixlore.dev>
References: <563627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563627/commits/8c860873785bfdea0908a7b2c287acb3e612b5d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyproj4/pyproj/compare/3.7.2...3.8.0

Changelog: https://github.com/pyproj4/pyproj/blob/refs/tags/3.8.0/docs/history.rst
---
 pkgs/development/python-modules/pyproj/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index d4ceed75a4ca..da6b66134fd8 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pytestCheckHook,
   replaceVars,
 
@@ -18,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pyproj";
-  version = "3.7.2";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyproj4";
     repo = "pyproj";
     tag = version;
-    hash = "sha256-WV344gxcmq08sIUVevn6uD50FSy4JvLt4aret5ZakYQ=";
+    hash = "sha256-+2wUMbswg2yltNMLPc9U8MbEFx2xKVWxGjP/TBfCjto=";
   };
 
   # force pyproj to use ${proj}
@@ -34,15 +33,6 @@ buildPythonPackage rec {
       proj = proj;
       projdev = proj.dev;
     })
-    # PROJ 9.8.0 compatibility
-    (fetchpatch2 {
-      url = "https://github.com/pyproj4/pyproj/pull/1557.diff?full_index=1";
-      hash = "sha256-3iK/JaQEgyQvPjybJF/ATxOy3fFl7q6aa9tdfsrhajM=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/pyproj4/pyproj/pull/1560.diff?full_index=1";
-      hash = "sha256-fr+lvDeVFDagc9aHzaQhyZtWK2sy5kR7iImJsuxW8Z4=";
-    })
   ];
 
   build-system = [
