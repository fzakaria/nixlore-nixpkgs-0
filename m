From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] formats: lib inheritance cleanup
Date: Sat, 24 Jan 2026 06:46:25 +0000
Message-ID: <483278.patch.c9c5d678e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <483278@nixpkgs.nixlore.dev>
References: <483278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483278/commits/c9c5d678e9a4a4c137aa2b48d540eb4e617f32e4
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

formats.nix is a massive file, and it inconsistently calls lib functions using
inherit and lib.*. This commit changes the file to uniformly inherit from lib.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/pkgs-lib/formats.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 46a0dfcfcfe9..a2ad5691d5ad 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -30,19 +30,18 @@ let
     ;
 
   inherit (lib.generators)
+    mkLuaInline
     mkValueStringDefault
     toGitINI
     toINI
     toINIWithGlobalSection
     toKeyValue
     toLua
-    mkLuaInline
+    toPlist
     ;
 
   inherit (lib.types)
-    serializableValueWith
     attrsOf
-    atom
     bool
     coercedTo
     either
@@ -55,6 +54,7 @@ let
     nullOr
     oneOf
     path
+    serializableValueWith
     str
     submodule
     ;
@@ -388,7 +388,7 @@ optionalAttrs allowAliases aliases
     // {
       generate =
         name: value:
-        lib.warn
+        warn
           "Direct use of `pkgs.formats.systemd` has been deprecated, please use `pkgs.formats.systemd { }` instead."
           rawFormat.generate
           name
@@ -801,7 +801,7 @@ optionalAttrs allowAliases aliases
             ''
         ) { };
       # Alias for mkLuaInline
-      lib.mkRaw = lib.mkLuaInline;
+      lib.mkRaw = mkLuaInline;
     };
 
   nixConf =
@@ -874,7 +874,7 @@ optionalAttrs allowAliases aliases
             ${mkKeyValuePairs (filterAttrs (key: _: isExtra key) value)}
             ${extraOptions}
           '';
-          checkPhase = lib.optionalString checkConfig (
+          checkPhase = optionalString checkConfig (
             if pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform then
               ''
                 echo "Ignoring validation for cross-compilation"
@@ -1051,7 +1051,7 @@ optionalAttrs allowAliases aliases
         in
         valueType;
 
-      generate = name: value: pkgs.writeText name (lib.generators.toPlist { inherit escape; } value);
+      generate = name: value: pkgs.writeText name (toPlist { inherit escape; } value);
     };
 
   hcl1 =
