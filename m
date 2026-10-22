From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl5Packages.buildPerlPackage: enable strictDeps and structuredAttrs by default
Date: Thu, 22 Oct 2026 09:40:14 +0000
Message-ID: <577260.patch.818cfeccca82@nixpkgs.nixlore.dev>
In-Reply-To: <577260@nixpkgs.nixlore.dev>
References: <577260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577260/commits/818cfeccca820dea9bc7672d6364c77867fd05f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md           |  2 +-
 .../perl-modules/generic/default.nix           | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index c3e571d8435d..1839935901be 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -13,7 +13,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `perlPackages.buildPerlPackage` and `perlPackages.buildPerlModule` now enable `strictDeps` and `__structuredAttrs` by default.
 
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 54d30ebbc446..2cf470fd3b05 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -36,6 +36,10 @@
 
   postPatch ? "patchShebangs .",
 
+  strictDeps ? true,
+
+  __structuredAttrs ? true,
+
   ...
 }@attrs:
 
@@ -44,6 +48,8 @@ lib.throwIf (attrs ? name)
 
   (
     let
+      inherit (lib) warn;
+
       defaultMeta = {
         homepage = "https://metacpan.org/dist/${attrs.pname}";
         inherit (perl.meta) platforms;
@@ -65,6 +71,18 @@ lib.throwIf (attrs ? name)
             nativeBuildInputs
             ++ (if !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) then [ perl.mini ] else [ perl ]);
 
+          __structuredAttrs =
+            if attrs.__structuredAttrs or false then
+              warn "Explicitly setting `__structuredAttrs = true;` for Perl package ${attrs.pname}-${attrs.version} is redundant" __structuredAttrs
+            else
+              __structuredAttrs;
+
+          strictDeps =
+            if attrs.strictDeps or false then
+              warn "Explicitly setting `strictDeps = true;` for Perl package ${attrs.pname}-${attrs.version} is redundant" strictDeps
+            else
+              strictDeps;
+
           inherit
             outputs
             doCheck
