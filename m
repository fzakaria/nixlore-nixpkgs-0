From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-vcs: use finalAttrs
Date: Sat, 03 Oct 2026 00:54:31 +0000
Message-ID: <569631.patch.8e47db2f938b@nixpkgs.nixlore.dev>
In-Reply-To: <569631@nixpkgs.nixlore.dev>
References: <569631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569631/commits/8e47db2f938b703b2250c5719f63b06e49dfd07e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hatch-vcs/default.nix         | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 8e96371db704..39a57da5bc90 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -6,19 +6,16 @@
   gitMinimal,
   hatchling,
   setuptools-scm,
-
-  doCheck ? false, # `gitMinimal` for tests depends on Rust, which depends on LLVM, which depends on `hatch-vcs`. So, disable tests by default to easily break the cycle.
-  hatch-vcs,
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
 
@@ -29,7 +26,8 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  inherit doCheck;
+  # `gitMinimal` for tests depends on Rust, which depends on LLVM, which depends on `hatch-vcs`. So, disable tests by default to easily break the cycle.
+  doCheck = false;
 
   nativeCheckInputs = [
     gitMinimal
@@ -43,13 +41,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hatch_vcs" ];
 
-  passthru.tests.withChecks = hatch-vcs.override { doCheck = true; };
+  passthru.tests.withChecks = finalAttrs.finalPackage.overrideAttrs { doInstallCheck = true; };
 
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
