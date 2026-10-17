From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.odsgenerator: 1.12.0 -> 1.16.0
Date: Sat, 17 Oct 2026 00:18:37 +0000
Message-ID: <575048.patch.914c4b3dcc8c@nixpkgs.nixlore.dev>
In-Reply-To: <575048@nixpkgs.nixlore.dev>
References: <575048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575048/commits/914c4b3dcc8c6f793f1b6e57a3706dd4c3a553fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdum/odsgenerator/compare/v1.12.0...v1.16.0
---
 pkgs/development/python-modules/odsgenerator/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/odsgenerator/default.nix b/pkgs/development/python-modules/odsgenerator/default.nix
index 8642be0be7ce..5e6f3aa3e7b3 100644
--- a/pkgs/development/python-modules/odsgenerator/default.nix
+++ b/pkgs/development/python-modules/odsgenerator/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odsgenerator";
-  version = "1.12.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odsgenerator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FfwyqNI5Hz2Muoe/VWgQigea6D042UoRbXDV9GNV4w4=";
+    hash = "sha256-yeLG84lK3inZvE934hzjAZ+155PGST5qNXUhzIh3UDg=";
   };
 
   build-system = [ uv-build ];
@@ -31,8 +31,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
     substituteInPlace tests/test_cli.py \
       --replace-fail '"odsgenerator"' "\"$out/bin/odsgenerator\""
   '';
