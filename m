From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.9.1 -> 3.9.2
Date: Wed, 18 Nov 2026 02:48:40 +0000
Message-ID: <589733.patch.1f56c1e93782@nixpkgs.nixlore.dev>
In-Reply-To: <589733@nixpkgs.nixlore.dev>
References: <589733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589733/commits/1f56c1e93782d1740cf012bcba45c774f2a864d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.9.1...v3.9.2

Changelog: https://github.com/Kozea/Radicale/releases/tag/v3.9.2
---
 pkgs/by-name/ra/radicale/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 03a83bc13eb0..977c43676aa5 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -2,19 +2,20 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  openssl,
   python3,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.9.1";
+  version = "3.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L47fNYeMwTj39baHE+eM6vQp5DFHU00eGsJ+L8qhaDU=";
+    hash = "sha256-fu9ITFgxEOc/P9PicK3OPV+UD/ZLNuv1RZbktAtggOg=";
   };
 
   build-system = with python3.pkgs; [
@@ -41,10 +42,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = [
+    openssl
+  ]
+  ++ (with python3.pkgs; [
     pytestCheckHook
     waitress
-  ];
+  ]);
 
   # skip tests which try to measure how long something takes; makes the build fail sometimes
   disabledTests = [ "delay" ];
