From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.odsparsator: 1.14.0 -> 1.16.0
Date: Sat, 17 Oct 2026 00:18:38 +0000
Message-ID: <575048.patch.d8f66f5231c6@nixpkgs.nixlore.dev>
In-Reply-To: <575048@nixpkgs.nixlore.dev>
References: <575048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575048/commits/d8f66f5231c6c5ef5f1c71f917560ffb20f246be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdum/odsparsator/compare/v1.14.0...v1.16.0
---
 pkgs/development/python-modules/odsparsator/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/odsparsator/default.nix b/pkgs/development/python-modules/odsparsator/default.nix
index e07cf0d6f22f..50adbdc36caf 100644
--- a/pkgs/development/python-modules/odsparsator/default.nix
+++ b/pkgs/development/python-modules/odsparsator/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odsparsator";
-  version = "1.14.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odsparsator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DpVWkspaZYYJHGYOrLte4JevH25xRzu38M2+QdFG22M=";
+    hash = "sha256-f/xrIcERB+rPK27lG+R2Dfy0/Qemqgn9PIch7KE17gs=";
   };
 
   build-system = [ uv-build ];
@@ -27,8 +27,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
     substituteInPlace tests/test_cli.py \
       --replace-fail '"odsparsator"' "\"$out/bin/odsparsator\""
   '';
