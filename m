From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] config.system.build.toplevel: Make assertions lazier
Date: Wed, 15 Jul 2026 17:48:53 +0000
Message-ID: <542309.patch.b88efb6a3b22@nixpkgs.nixlore.dev>
In-Reply-To: <542309@nixpkgs.nixlore.dev>
References: <542309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542309/commits/b88efb6a3b22394712b96922828c4f65331c44ee
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluating the name attribute (e.g. in `nix flake show`) shouldn't
trigger the instantiation of thousands of derivations, but checking
the module system assertions as a dependency of the WHNF of `toplevel`
causes that to happen. So move those assertions under an arbitrary
non-name, non-meta attribute (obviously they will still be checked
when actually instantiating the system).
---
 nixos/modules/system/activation/top-level.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 7ada1c4ae29f..c374e45a66b0 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -60,7 +60,8 @@ let
       name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
       preferLocalBuild = true;
       allowSubstitutes = false;
-      buildCommand = systemBuilder;
+      # We handle assertions here so that merely evaluating the name attribute (e.g. in `nix flake show`) doesn't trigger heavy instantiations.
+      buildCommand = lib.asserts.checkAssertWarn config.assertions config.warnings systemBuilder;
 
       systemd = config.systemd.package;
 
@@ -74,9 +75,6 @@ let
     }
   );
 
-  # Handle assertions and warnings
-  baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
-
   # Replace runtime dependencies
   system =
     let
@@ -84,7 +82,7 @@ let
     in
     if replacements == [ ] then
       # Avoid IFD if possible, by sidestepping replaceDependencies if no replacements are specified.
-      baseSystemAssertWarn
+      baseSystem
     else
       (pkgs.replaceDependencies.override {
         replaceDirectDependencies = pkgs.replaceDirectDependencies.override {
@@ -92,7 +90,7 @@ let
         };
       })
         {
-          drv = baseSystemAssertWarn;
+          drv = baseSystem;
           inherit replacements cutoffPackages;
         };
 
