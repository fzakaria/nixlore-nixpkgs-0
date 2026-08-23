From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.pytest-forked: 1.6.0 -> 1.7.5
Date: Sun, 23 Aug 2026 23:50:50 +0000
Message-ID: <555900.patch.30d64aed750c@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/30d64aed750ca43f41f0c1ffa8b568f12fcfd38f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-forked/compare/v1.6.0...v1.7.5

Changelog: https://github.com/pytest-dev/pytest-forked/blob/refs/tags/v1.7.5/CHANGELOG.rst
---
 .../python-modules/pytest-forked/default.nix  | 42 ++++---------------
 1 file changed, 7 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index 03fddb9abb2b..26c4123b0d74 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -4,71 +4,43 @@
   buildPythonPackage,
   pythonAtLeast,
   fetchFromGitHub,
-  fetchpatch2,
   setuptools,
   setuptools-scm,
-  wheel,
-  py,
   pytest,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-forked";
-  version = "1.6.0";
+  version = "1.7.5";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-forked";
-    tag = "v${version}";
-    hash = "sha256-owkGwF5WQ17/CXwTsIYJ2AgktekRB4qhtsDxR0LCI/k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RPuJAukcfVjZHZQ+a/bxADhY3BJKmSe3S/6eHUG3kYQ=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/pytest-dev/pytest-forked/actions
-      name = "pytest8-compat.patch";
-      url = "https://github.com/pytest-dev/pytest-forked/commit/b2742322d39ebda97d5170922520f3bb9c73f614.patch";
-      hash = "sha256-tTRW0p3tOotQMtjjJ6RUKdynsAnKRz0RAV8gAUHiNNA=";
-    })
-    # https://github.com/pytest-dev/pytest-forked/pull/96
-    ./pytest9-compat.patch
-  ];
-
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [ py ];
-
   nativeCheckInputs = [
-    py
     pytestCheckHook
   ];
 
-  disabledTests =
-    if (pythonAtLeast "3.12" && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then
-      [
-        # non reproducible test failure on hydra, works on community builder
-        # https://hydra.nixos.org/build/252537267
-        "test_xfail"
-      ]
-    else
-      null;
-
   setupHook = ./setup-hook.sh;
 
   meta = {
-    changelog = "https://github.com/pytest-dev/pytest-forked/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/pytest-dev/pytest-forked/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Run tests in isolated forked subprocesses";
     homepage = "https://github.com/pytest-dev/pytest-forked";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
