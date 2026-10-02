From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.8 -> 2.3.13
Date: Fri, 02 Oct 2026 21:03:11 +0000
Message-ID: <569581.patch.6d9db8c1b8aa@nixpkgs.nixlore.dev>
In-Reply-To: <569581@nixpkgs.nixlore.dev>
References: <569581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569581/commits/6d9db8c1b8aa74579291d18952e1bb09fd36e46f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.8...2.3.13

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.13
---
 pkgs/development/python-modules/mhcflurry/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index c83aee4678b2..d8f9f2d27455 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.8";
+  version = "2.3.13";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-W9tNI1MC1SJ5RUT/Ahc/NOycU7p04+MeKazt+G8e3qg=";
+    hash = "sha256-G0lgTdeBVE1+ZTAJyP8XpYLkTZoKQGs2h/pVVkxsGOA=";
   };
 
   build-system = [
@@ -118,6 +118,10 @@ buildPythonPackage (finalAttrs: {
     # (`#!/usr/bin/env python3` shebang)
     "test_eval_paper_figures_external_predictors_adds_columns"
 
+    # Flaky: relies on `os.utime(path, None)` producing a strictly newer mtime than a file
+    # written just before, which fails with coarse filesystem timestamps (seen on aarch64-linux)
+    "test_interrupted_dual_format_calibration_loads_the_newer_file"
+
     # Release tooling: requires the source tree to be a git checkout
     "test_brev_postprocess_archive_includes_release_holdout"
     "test_deploy_creates_draft_noninteractively_with_release_notes"
