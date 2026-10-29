From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.testresources: drop unused pbr dependency
Date: Thu, 29 Oct 2026 05:01:51 +0000
Message-ID: <580384.patch.7d5eb9674e93@nixpkgs.nixlore.dev>
In-Reply-To: <580384@nixpkgs.nixlore.dev>
References: <580384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580384/commits/7d5eb9674e93f846fb8f55d0ea6a8d010c9daf23
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testresources switched to hatchling in 2.1.2 and no longer references
pbr anywhere. The dependency was dropped in #561082 but reintroduced by
the python-updates merge (#554025).
---
 pkgs/development/python-modules/testresources/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
index dba4d6445bd3..9aa659952bc5 100644
--- a/pkgs/development/python-modules/testresources/default.nix
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -5,7 +5,6 @@
   fixtures,
   hatch-vcs,
   hatchling,
-  pbr,
   pytestCheckHook,
   testtools,
 }:
@@ -27,16 +26,12 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  dependencies = [ pbr ];
-
   nativeCheckInputs = [
     fixtures
     testtools
     pytestCheckHook
   ];
 
-  env.PBR_VERSION = finalAttrs.version;
-
   meta = {
     description = "Pyunit extension for managing expensive test resources";
     homepage = "https://launchpad.net/testresources";
