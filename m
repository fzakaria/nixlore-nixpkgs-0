From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: test the package before reading config
Date: Sun, 09 Aug 2026 21:07:09 +0000
Message-ID: <550905.patch.495117063aac@nixpkgs.nixlore.dev>
In-Reply-To: <550905@nixpkgs.nixlore.dev>
References: <550905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550905/commits/495117063aac2f84ddc36ed694e9da0752ef87f8
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking a derivation's validity read `config.allowUnfree` and
`config.allowBroken` before looking at the package at all, so both were
forced even for packages that are neither unfree nor broken.

That is a latent cycle. Nixpkgs accepts `config` as a function, and such a
function is passed `pkgs`, so demanding a `config` option while `pkgs` is
still being evaluated closes a loop. On Darwin the loop really does close,
because the final stdenv stage asserts

    assert prevStage.libiconv == prevStage.darwin.libiconv;

and comparing two derivations forces `outPath`, which
`lib.extendDerivation` guards behind the derivation's validity, which
reads `config`. So

    (import <nixpkgs> {
      system = "aarch64-darwin";
      config = { lib, pkgs }: { allowUnfree = lib.isAttrs pkgs; };
    }).config.allowUnfree

fails with an infinite recursion, while the same expression evaluates on
x86_64-linux, whose stdenv never forces a derivation while the package set
is still being assembled.

Test `meta.license` and `meta.broken` before reaching for `config`. Both
decisions stay hoisted out of the per-package lambdas, so nothing is
specialised per call and no lookup moves into the hot path; the resulting
derivations are unchanged.

`tests.config-nix-unit.testStandaloneConfigFunctionPkgs` covers the
expression above. It has been failing on aarch64-darwin in every
nixpkgs-review, since that derivation takes the whole tree as a build
input and is rebuilt for every pull request.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/check-meta.nix |  9 ++++++++-
 pkgs/stdenv/generic/problems.nix   | 18 ++++++++++++------
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7532a02ffd1c..da9e035cabdd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -469,7 +469,14 @@ let
       }
 
     # --- Put checks that can be ignored here ---
-    else if hasDeniedUnfreeLicense attrs && !(nonEmptyAllowList && hasAllowlistedLicense attrs) then
+    # Testing the license first keeps `config` unforced for packages that are
+    # not unfree, which would otherwise be a cycle when `config` is a function,
+    # as those are passed `pkgs`.
+    else if
+      hasUnfreeLicense attrs
+      && hasDeniedUnfreeLicense attrs
+      && !(nonEmptyAllowList && hasAllowlistedLicense attrs)
+    then
       {
         reason = "unfree";
         msg = "has an unfree license (‘${showLicense attrs.meta.license}’)";
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 887242e53684..9ead4dad827f 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -111,13 +111,19 @@ rec {
               lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2605)
                 "config.allowBrokenPredicate is deprecated, use config.problems.handlers.myPackage.broken = \"warn\" for individual packages instead."
                 config.allowBrokenPredicate;
+
+            # Testing `meta.broken` first keeps `config` unforced for packages
+            # that are not broken, which would otherwise be a cycle when
+            # `config` is a function, as those are passed `pkgs`.
+            denied =
+              if allowBroken then
+                _: false
+              else if config ? allowBrokenPredicate then
+                attrs: !allowBrokenPredicate attrs
+              else
+                _: true;
           in
-          if allowBroken then
-            attrs: false
-          else if config ? allowBrokenPredicate then
-            attrs: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
-          else
-            attrs: attrs ? meta.broken && attrs.meta.broken;
+          attrs: attrs ? meta.broken && attrs.meta.broken && denied attrs;
         value.message = "This package is broken.";
       };
     };
