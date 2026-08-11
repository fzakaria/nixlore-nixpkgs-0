From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] stdenv.mkDerivation: group the content-addressed attributes
Date: Tue, 11 Aug 2026 14:15:55 +0000
Message-ID: <551506.patch.c8d2b8ef0a20@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/c8d2b8ef0a2009b63513b5a11cd713883fbde877
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    sets.elements  11838098 -> 11821097   -17001   (3 per derivation)
    sets.bytes    224289152 -> 224017136  -272016  (16 bytes per slot)

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/stdenv/generic/make-derivation.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 358e611de209..0d39c220d19b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -754,13 +754,6 @@ let
 
           inherit outputs;
 
-          # When the derivations is content addressed provide default values
-          # for outputHashMode and outputHashAlgo because most people won't
-          # care about these anyways
-          ${if __contentAddressed then "__contentAddressed" else null} = __contentAddressed;
-          ${if __contentAddressed then "outputHashAlgo" else null} = attrs.outputHashAlgo or "sha256";
-          ${if __contentAddressed then "outputHashMode" else null} = attrs.outputHashMode or "recursive";
-
           ${if enableParallelBuilding then "enableParallelBuilding" else null} = enableParallelBuilding;
           ${if enableParallelBuilding then "enableParallelChecking" else null} =
             attrs.enableParallelChecking or true;
@@ -908,7 +901,19 @@ let
               );
         };
       in
-      derivationArg;
+      derivationArg
+      // (
+        if __contentAddressed then
+          {
+            __contentAddressed = true;
+            # Provide default values for outputHashMode and outputHashAlgo
+            # because most people won't care about these anyways.
+            outputHashAlgo = attrs.outputHashAlgo or "sha256";
+            outputHashMode = attrs.outputHashMode or "recursive";
+          }
+        else
+          { }
+      );
 
   mkDerivationSimple =
     overrideAttrs:
