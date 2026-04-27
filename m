From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] writeTextFile: expose __getDeprecatedCheckPhase[-forceThrow]
Date: Mon, 27 Apr 2026 15:43:35 +0000
Message-ID: <514080.patch.7afc6c4879b0@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/7afc6c4879b0440339dbe953567be561e9ce2d45
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose passthru.__getDeprecatedCheckPhase to access checkPhase
for derived constructor migration.

Expose passthru.__getDeprecatedCheckPhase.forceThrow for tests.
---
 .../build-support/trivial-builders/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 66daf3c4db7c..8d21740b87ad 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -126,7 +126,9 @@ rec {
           n: alt:
           let
             handle =
-              if lib.oldestSupportedReleaseIsAtLeast 2611 then
+              if finalAttrs.passthru.__getDeprecatedCheckPhase-forceThrow then
+                throw
+              else if lib.oldestSupportedReleaseIsAtLeast 2611 then
                 throw
               else if lib.oldestSupportedReleaseIsAtLeast 2605 then
                 lib.warn
@@ -136,7 +138,7 @@ rec {
           in
           lib.optionalString (finalAttrs ? ${n} && finalAttrs.${n} != "" && finalAttrs.${n} != null) (
             handle ''
-              writeTextFile: ${name}: Deprecated ${n} found at ${pos.file}:${toString pos.line}
+              ${finalAttrs.passthru.__getDeprecatedCheckPhase-constructorName}: ${name}: Deprecated ${n} found at ${pos.file}:${toString pos.line}
                 Use ${alt} instead.
             '' finalAttrs.${n}
           );
@@ -206,7 +208,17 @@ rec {
           }
           // meta
           // derivationArgs.meta or { };
-        passthru = passthru // derivationArgs.passthru or { };
+        passthru = {
+          # Configure the checkPhase copatibility layer.
+          # Enable us to test the error-throwing behaviour (and the corresponding mitigations) before turning it on globally.
+          # TODO(@ShamrockLee): Remove after throwing is turned on globally.
+          __getDeprecatedCheckPhase-forceThrow = false;
+          # Facilitate derived build helpers' access to the deprecated checkPhase
+          # TODO(@ShamrockLee) Remove after `checkPhase` is fully deprecated and no longer handled.
+          __getDeprecatedCheckPhase = getDeprecatedPhase "checkPhase" "installCheckPhase";
+        }
+        // passthru
+        // derivationArgs.passthru or { };
       }
       // removeAttrs derivationArgs [
         "passAsFile"
