From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.{poetry-core,tomlkit}: disable checks
Date: Thu, 20 Aug 2026 10:28:20 +0000
Message-ID: <554653.patch.96217f333ca0@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653/commits/96217f333ca0682534521dcb7794b3480dbfc07f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid bootstrap issues caused by packages required when running the
checks, skip the check phase as part of building poetcy-core and
tomlkit.  To avoid losing the benefit of those checks, add them back in
outside the dependency chain within `passthru.tests`.
---
 .../python-modules/poetry-core/default.nix        | 15 +++++++++++++++
 .../python-modules/tomlkit/default.nix            | 15 +++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index fd6933f9ca15..258f826779bc 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -12,6 +12,15 @@
   tomli-w,
   trove-classifiers,
   virtualenv,
+
+  # Disable checks by default, as checks require gitMinimal, which eventually
+  # depends on hatchling, which depends on tomlkit, which depends on
+  # poetry-core, leading to infinite recursion.
+  doCheck ? false,
+
+  # self-reference for tests, since finalAttrs.finalPackage exposes neither
+  # `override` nor `overridePythonAttrs`.
+  poetry-core,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Io2VpLxnJesO4QohsunD7ogr87NiNjGeTmEl9wFswkw=";
   };
 
+  inherit doCheck;
+
   nativeCheckInputs = [
     build
     gitMinimal
@@ -56,6 +67,10 @@ buildPythonPackage (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
 
+  # In passthru.tests, build with the check phase enabled, since that'll be
+  # outside the bootstrap dependency chain.
+  passthru.tests.withChecks = poetry-core.override { doCheck = true; };
+
   meta = {
     changelog = "https://github.com/python-poetry/poetry-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Poetry PEP 517 Build Backend";
diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
index 8a6556de6954..eaab81fe5dc0 100644
--- a/pkgs/development/python-modules/tomlkit/default.nix
+++ b/pkgs/development/python-modules/tomlkit/default.nix
@@ -9,6 +9,15 @@
   # tests
   pytestCheckHook,
   pyyaml,
+
+  # Disable checks by default, as checks require pytest, which eventually
+  # depends on hatchling, which depends on tomlkit, leading to infinite
+  # recursion.
+  doCheck ? false,
+
+  # self-reference for tests, since finalAttrs.finalPackage exposes neither
+  # `override` nor `overridePythonAttrs`.
+  tomlkit,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,6 +32,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  inherit doCheck;
+
   nativeCheckInputs = [
     pyyaml
     pytestCheckHook
@@ -30,6 +41,10 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "tomlkit" ];
 
+  # In passthru.tests, build with the check phase enabled, since that'll be
+  # outside the bootstrap dependency chain.
+  passthru.tests.withChecks = tomlkit.override { doCheck = true; };
+
   meta = {
     homepage = "https://github.com/sdispater/tomlkit";
     changelog = "https://github.com/sdispater/tomlkit/blob/${finalAttrs.version}/CHANGELOG.md";
