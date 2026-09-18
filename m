From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ngit: 3.0.3 -> 3.1.0
Date: Fri, 18 Sep 2026 15:07:47 +0000
Message-ID: <564621.patch.f3a901b3425f@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/f3a901b3425fbc647b29742f2b0d231885223395
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the canonical v3.1.0 release alongside the Grasp 3.1.1 release it
uses upstream. Extend the existing shell substitution to the new install
lookup fixtures, which generate scripts after ordinary shebang patching.

Keep system libgit2/libssh2, debug workspace checks and platform conditions.
The locked libgit2 bindings accept the packaged 1.9.7 library. No backports
or changes to upstream test deadlines are introduced.

Validation: canonical source and locked crate checksums checked and Cargo
staging hash computed. Formatting, parsing and Linux, Darwin, ARM cross and
UCRT64 evaluation pass; non-executable cross checks omit Grasp. Full builds
and multi-platform review remain pending. Missing paths in this VM's Nix
store prevented ordinary sandboxed dependency-hash validation.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ng/ngit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ng/ngit/package.nix b/pkgs/by-name/ng/ngit/package.nix
index 17db596d3fd3..3959b2c04fc1 100644
--- a/pkgs/by-name/ng/ngit/package.nix
+++ b/pkgs/by-name/ng/ngit/package.nix
@@ -26,7 +26,7 @@ assert lib.assertMsg (
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ngit";
-  version = "3.0.3";
+  version = "3.1.0";
 
   __structuredAttrs = true;
 
@@ -36,16 +36,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchgit {
     url = "https://ngit.dev/ngit.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EjS0HAsRK8ARl4Km48qAunEY9bLha4DFbaaLax+SS8I=";
+    hash = "sha256-Tze+YFScwxcdBO2wqNLa3golC9vCCeeeq1+IZtJtD9I=";
   };
 
-  cargoHash = "sha256-aDUE2EdL3zL1SIyTgd3Ge5egH2vZh89+ZOVrIkQY4Eg=";
+  cargoHash = "sha256-sCECc3GSvj6+PDAewbvRHKLtf23qa+PxDAd42gUuYbY=";
 
   postPatch = lib.optionalString stdenv.hostPlatform.isUnix ''
     # These fixtures create executable scripts after ordinary shebang patching.
     substituteInPlace src/lib/self_update.rs tests/installer_templates.rs \
       --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
-    substituteInPlace tests/remote_helper_launcher.rs \
+    substituteInPlace src/lib/install_lookup.rs tests/remote_helper_launcher.rs \
       --replace-fail '#!/bin/sh' '#!${stdenv.shell}'
   '';
 
