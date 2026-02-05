From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hspellDicts: remove broken package set
Date: Thu, 05 Feb 2026 14:06:05 +0000
Message-ID: <487250.patch.2064ee8466dd@nixpkgs.nixlore.dev>
In-Reply-To: <487250@nixpkgs.nixlore.dev>
References: <487250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487250/commits/2064ee8466dd651f78b78cf52cf9778bac1b7456
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hspellDicts (aspell, hunspell, myspell Hebrew dictionaries) have been
marked broken since NixOS 24.05 and remain unfixed.

Per RFC 180, packages broken for a full release cycle are subject
to removal.

https://github.com/NixOS/rfcs/pull/180
---
 pkgs/development/libraries/hspell/dicts.nix | 58 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/development/libraries/hspell/dicts.nix

diff --git a/pkgs/development/libraries/hspell/dicts.nix b/pkgs/development/libraries/hspell/dicts.nix
deleted file mode 100644
index a2a47c5aef1a..000000000000
--- a/pkgs/development/libraries/hspell/dicts.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  hspell,
-}:
-
-let
-  dict =
-    variant: a:
-    stdenv.mkDerivation (
-      {
-        inherit (hspell)
-          version
-          src
-          patches
-          postPatch
-          nativeBuildInputs
-          ;
-        buildFlags = [ variant ];
-
-        meta =
-          hspell.meta
-          // {
-            broken = true;
-            description = "${variant} Hebrew dictionary";
-          }
-          // (lib.optionalAttrs (a ? meta) a.meta);
-      }
-      // (removeAttrs a [ "meta" ])
-    );
-in
-{
-  recurseForDerivations = true;
-
-  aspell = dict "aspell" {
-    pname = "aspell-dict-he";
-
-    installPhase = ''
-      mkdir -p $out/lib/aspell
-      cp -v he_affix.dat he.wl $out/lib/aspell'';
-  };
-
-  myspell = dict "myspell" {
-    pname = "myspell-dict-he";
-
-    installPhase = ''
-      mkdir -p $out/lib/myspell
-      cp -v he.dic he.aff $out/lib/myspell'';
-  };
-
-  hunspell = dict "hunspell" {
-    pname = "hunspell-dict-he";
-
-    installPhase = ''
-      mkdir -p $out/lib
-      cp -rv hunspell $out/lib'';
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 70cfdeb0ebca..0587e09557b6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -846,6 +846,7 @@ mapAliases {
   hostPlatform = warnAlias "'hostPlatform' has been renamed to/replaced by 'stdenv.hostPlatform'" stdenv.hostPlatform; # Converted to warning 2025-10-28
   hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = throw "'hpp-fcl' has been renamed to/replaced by 'coal'"; # Converted to throw 2025-10-27
+  hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a985cf429e7..8c3196abf664 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6735,8 +6735,6 @@ with pkgs;
 
   highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
 
-  hspellDicts = callPackage ../development/libraries/hspell/dicts.nix { };
-
   hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
 
   hunspellDictsChromium = recurseIntoAttrs (
