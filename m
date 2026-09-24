From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.hatch-vcs: disable checks by default
Date: Thu, 24 Sep 2026 13:45:48 +0000
Message-ID: <566516.patch.8282db6d8989@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516/commits/8282db6d8989f0eb477f0fcf998e2eaf358c9467
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hatch-vcs' test suite needs Git, and this package ends up in the build
closure of rustc via LLVM's Python dependencies.  Git is going to require
Rust to build in the near future, at which point that test dependency
becomes an infinite recursion.

Disable the check phase by default and add a build with checks enabled to
passthru.tests, so the tests still get run, but outside the bootstrap
dependency chain.

Assisted-by: GitHub Copilot CLI 1.0.82 / Claude Opus 5
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 .../python-modules/hatch-vcs/default.nix      | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 85eeb8176a0e..3124dea9f43d 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -6,16 +6,25 @@
   gitMinimal,
   hatchling,
   setuptools-scm,
+
+  # Disable checks by default, as they require gitMinimal, which is built with
+  # Rust, and rustc's build depends on this package, leading to infinite
+  # recursion.
+  doCheck ? false,
+
+  # self-reference for tests, since finalAttrs.finalPackage exposes neither
+  # `override` nor `overridePythonAttrs`.
+  hatch-vcs,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hatch-vcs";
   version = "0.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "hatch_vcs";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-A5X6EmlANAIVCQw0Siv04qd7y+faqxb0Gze5jJWAn/k=";
   };
 
@@ -26,6 +35,8 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  inherit doCheck;
+
   nativeCheckInputs = [
     gitMinimal
     pytestCheckHook
@@ -38,11 +49,15 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hatch_vcs" ];
 
+  # In passthru.tests, build with the check phase enabled, since that'll be
+  # outside the bootstrap dependency chain.
+  passthru.tests.withChecks = hatch-vcs.override { doCheck = true; };
+
   meta = {
-    changelog = "https://github.com/ofek/hatch-vcs/releases/tag/v${version}";
+    changelog = "https://github.com/ofek/hatch-vcs/releases/tag/v${finalAttrs.version}";
     description = "Plugin for Hatch that uses your preferred version control system (like Git) to determine project versions";
     homepage = "https://github.com/ofek/hatch-vcs";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cpcloud ];
   };
-}
+})
