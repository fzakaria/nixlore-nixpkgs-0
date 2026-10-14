From: =?utf-8?q?=E8=94=A1=E4=BA=8E=E9=A3=9B?= <54766809+zhmgczh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnatPackages.gnatprove: report unsupported GNAT via meta.problems
Date: Wed, 14 Oct 2026 15:50:44 +0000
Message-ID: <574045.patch.69775f38f824@nixpkgs.nixlore.dev>
In-Reply-To: <574045@nixpkgs.nixlore.dev>
References: <574045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574045/commits/69775f38f824ad7b04e705e01f4e2291b7e92107
X-GitHub-Login: zhmgczh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default GNAT was bumped to 16, `gnatprove` (that is,
`gnatPackages.gnatprove`) and `gnat16Packages.gnatprove` evaluate to
`null`, because gnatprove has not been packaged for GNAT 16 yet. CI
silently skips a `null` attribute, and users referencing it get an error
that names neither the package nor the reason:

    error: A definition for option `environment.systemPackages."[definition 1-entry 47]"' is not of type `package'. Definition values:
    - In `/etc/nixos/configuration.nix': null

Always call the package instead, and mark it broken through a
`meta.problems` entry when there is no spark2014 source for the GNAT
version, as buildPythonPackage does for unsupported interpreters. Users
now get:

    error: Refusing to evaluate package 'gnatprove-fsf-16' in .../pkgs/development/ada-modules/gnatprove/default.nix:179 because it has problems:
    - unsupported-gnat-version (kind "broken"): GNATprove depends on a specific GNAT version and has not been packaged for GNAT 16 yet.
    Use gnat15Packages.gnatprove (together with gnat15 and gnat15Packages.gprbuild) instead.

A plain `throw` cannot replace the `null`: ci/eval/pre-eval.nix does not
catch errors from attributes of the package sets it recurses into, so
Nixpkgs would fail to evaluate in CI.

No rebuilds: the derivations of gnat{13,14,15}Packages.gnatprove are
unchanged. Packaging GNATprove FSF 16 (branch fsf-16 of
AdaCore/spark2014) is left for a follow-up.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Fable 5.1)
---
 .../ada-modules/gnatprove/default.nix         | 21 ++++++++++++++-----
 pkgs/top-level/ada-packages.nix               | 11 +++-------
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index 1710885326cc..fb39f385a96b 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -98,16 +98,18 @@ let
     };
   };
 
-  thisSpark =
-    spark2014.${gnat_version}
-      or (throw "GNATprove depends on a specific GNAT version and can't be built using GNAT ${gnat_version}.");
+  # null if gnatprove has not been packaged for this GNAT version yet, see meta.problems
+  thisSpark = spark2014.${gnat_version} or null;
+
+  latestSupportedGnat = lib.last (lib.sort lib.versionOlder (lib.attrNames spark2014));
 
 in
 stdenvNoCC.mkDerivation {
   pname = "gnatprove";
-  version = "fsf-${gnat_version}_${thisSpark.commit_date}";
+  version =
+    "fsf-${gnat_version}" + lib.optionalString (thisSpark != null) "_${thisSpark.commit_date}";
 
-  src = thisSpark.src;
+  src = thisSpark.src or null;
 
   patches = thisSpark.patches or [ ];
 
@@ -179,5 +181,14 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.jiegec ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
+    problems = lib.optionalAttrs (thisSpark == null) {
+      unsupported-gnat-version = {
+        kind = "broken";
+        message = ''
+          GNATprove depends on a specific GNAT version and has not been packaged for GNAT ${gnat_version} yet.
+          Use gnat${latestSupportedGnat}Packages.gnatprove (together with gnat${latestSupportedGnat} and gnat${latestSupportedGnat}Packages.gprbuild) instead.
+        '';
+      };
+    };
   };
 }
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 1a4cf5f751c1..729e7045154c 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -21,14 +21,9 @@ makeScopeWithSplicing' {
 
       xmlada = self.callPackage ../development/ada-modules/xmlada { };
 
-      gnatprove =
-        # They haven't released a version of gnatprove for gnat16 yet
-        if lib.versionOlder gnat.version "16" then
-          self.callPackage ../development/ada-modules/gnatprove {
-            ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
-          }
-        else
-          null;
+      gnatprove = self.callPackage ../development/ada-modules/gnatprove {
+        ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
+      };
 
       gnatcoll-core = self.callPackage ../development/ada-modules/gnatcoll/core.nix { };
 
