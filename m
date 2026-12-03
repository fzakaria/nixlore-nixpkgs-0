From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.pysenz: 1.1.2 -> 1.2.0
Date: Thu, 03 Dec 2026 01:25:35 +0000
Message-ID: <596878.patch.62e7d516458a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/62e7d516458a773848d5228ea68b223b3c0a801a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nordicopen/pysenz/compare/v1.1.2...v1.2.0

Changelog: https://github.com/nordicopen/pysenz/releases/tag/v1.2.0
---
 pkgs/development/python-modules/pysenz/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysenz/default.nix b/pkgs/development/python-modules/pysenz/default.nix
index 6ec4dd6657a2..c643e8524147 100644
--- a/pkgs/development/python-modules/pysenz/default.nix
+++ b/pkgs/development/python-modules/pysenz/default.nix
@@ -2,28 +2,33 @@
   authlib,
   buildPythonPackage,
   fetchFromGitHub,
-  httpx,
+  httpx2,
   lib,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pysenz";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nordicopen";
     repo = "pysenz";
     tag = "v${version}";
-    hash = "sha256-jUOIapzoDjfX6nVX4Dcc356uRnQNEu2OQIcm4D3ceh8=";
+    hash = "sha256-EToES7VlKWy2i2uzWjkHP6JwxH8FYBKheBUf8Y8Oc0I=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools>=84.2.1' setuptools
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
     authlib
-    httpx
+    httpx2
   ];
 
   pythonRelaxDeps = [ "authlib" ];
