From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mkDerivation: let c2hs use GNU17 standard with gcc 15
Date: Wed, 11 Mar 2026 10:45:34 +0000
Message-ID: <498799.patch.893971f9f50d@nixpkgs.nixlore.dev>
In-Reply-To: <498799@nixpkgs.nixlore.dev>
References: <498799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498799/commits/893971f9f50d925909a7f675b79b9c9865ca903f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, upstream has not responded at all w.r.t. the incompatibility
between GCC 15's pre processor output and language-c/c2hs. Also it looks
like a fix would require a breaking change to language-c which makes patching
this in Nixpkgs hard.

I've opted to instead work around this by instructing c2hs to pass --std=gnu17
to the C pre-processor if we're using GCC (judging by the darwin builds, clang
is fine at the moment). We can do this globally using the --c2hs-option
configure flag which does not cause issues even if the package doesn't use
c2hs.

The standard downgrade should not cause trouble since there is no way for
c2hs users to actually use C23, but we offer a way to disable the flag being
passed just to be safe.

Resolves #478368 (though we should look for a better solution).
---
 .../haskell-modules/generic-builder.nix          | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index e8d85a3e120b..95bf3c1f20eb 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -263,6 +263,19 @@ in
     isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup,
   # iserv-proxy needs local network access
   __darwinAllowLocalNetworking ? stdenv.hostPlatform.isDarwin && enableExternalInterpreter,
+  # Set the C standard for the C pre-processor output c2hs takes as its input. Use
+  # $CC's default if `null`.
+  #
+  # c2hs does not support relatively common elements of C23 syntax (e.g. the bool keyword),
+  # so we need to force the use of an older C standard if we're using GCC 15. Unfortunately,
+  # fixing c2hs without upstream involvement is hard since it probably requires a breaking
+  # change to language-c.
+  # This option will likely be removed after the upstream issue is solved.
+  # See https://github.com/haskell/c2hs/issues/300,
+  # https://github.com/visq/language-c/pull/104,
+  # https://github.com/NixOS/nixpkgs/issues/478368 (krank:ignore-line),
+  # https://github.com/NixOS/nixpkgs/issues/475479 (krank:ignore-line).
+  __c2hsCppStandard ? if stdenv.hasCC && stdenv.cc.isGNU then "gnu17" else null,
 }@args:
 
 assert editedCabalFile != null -> revision != null;
@@ -389,6 +402,9 @@ let
   ++ optionals stdenv.hasCC [
     "--with-gcc=$CC" # Clang won't work without that extra information.
   ]
+  ++ optionals (stdenv.hasCC && __c2hsCppStandard != null) [
+    "--c2hs-option=--cppopts=-std=${__c2hsCppStandard}"
+  ]
   ++ [
     "--package-db=$packageConfDir"
     (optionalString (
