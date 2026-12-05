From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdm-backend: run tests in passthru.tests
Date: Sat, 05 Dec 2026 15:59:35 +0000
Message-ID: <597989.patch.32416d1058a2@nixpkgs.nixlore.dev>
In-Reply-To: <597989@nixpkgs.nixlore.dev>
References: <597989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597989/commits/32416d1058a2d109c355524ef019d31a4eac70d3
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pdm-backend's test suite needs gitMinimal and mercurial. As a build
backend, pdm-backend is in the build closure of many packages, so any
update of git or mercurial rebuilt all of them.

On current staging for x86_64-linux, a mercurial update rebuilds ~9k
attributes, ~8k of which only through pdm-backend's nativeCheckInputs
(see issue https://github.com/NixOS/nixpkgs/issues/597980).

This now avoids that by disabling the tests by default and running them
in passthru.tests.withChecks instead, as hatch-vcs and poetry-core do.
---
 pkgs/development/python-modules/pdm-backend/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index e05e476aec13..0522e492be33 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -9,6 +9,11 @@
   mercurial,
   pytestCheckHook,
   setuptools,
+
+  # Tests need gitMinimal and mercurial: run them in passthru.tests, so that
+  # updating these does not rebuild everything built with pdm-backend.
+  doCheck ? false,
+  pdm-backend,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +32,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pdm.backend" ];
 
+  inherit doCheck;
+
   nativeCheckInputs = [
     editables
     gitMinimal
@@ -46,6 +53,8 @@ buildPythonPackage rec {
 
   setupHook = ./setup-hook.sh;
 
+  passthru.tests.withChecks = pdm-backend.override { doCheck = true; };
+
   meta = {
     homepage = "https://github.com/pdm-project/pdm-backend";
     changelog = "https://github.com/pdm-project/pdm-backend/releases/tag/${version}";
