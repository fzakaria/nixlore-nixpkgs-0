From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qh3: fix build
Date: Sat, 31 Oct 2026 17:59:32 +0000
Message-ID: <581483.patch.0dfde3a05afa@nixpkgs.nixlore.dev>
In-Reply-To: <581483@nixpkgs.nixlore.dev>
References: <581483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581483/commits/0dfde3a05afa48c39932a94ce37e39ba0c5f7d73
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
---
 pkgs/development/python-modules/qh3/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
index a96d04da4cca..ae94d4929dec 100644
--- a/pkgs/development/python-modules/qh3/default.nix
+++ b/pkgs/development/python-modules/qh3/default.nix
@@ -1,10 +1,12 @@
 {
+  aws-lc,
   buildPythonPackage,
   cmake,
   cryptography,
   dnspython,
   fetchFromGitHub,
   lib,
+  pkg-config,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -31,6 +33,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
@@ -38,6 +41,10 @@ buildPythonPackage (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
+  buildInputs = [
+    aws-lc
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isGNU [
       "-Wno-error=stringop-overflow"
