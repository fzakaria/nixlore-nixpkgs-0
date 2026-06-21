From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv.mkDerivation: use checkedDerivation
Date: Sun, 21 Jun 2026 00:00:58 +0000
Message-ID: <533770.patch.430daaf89a8f@nixpkgs.nixlore.dev>
In-Reply-To: <533770@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770/commits/430daaf89a8f5a11422fbd6800d656167100cb87
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..af145a7a6fd0 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -12,13 +12,13 @@ let
   inherit (lib)
     all
     attrNames
+    checkedDerivation
     concatLists
     concatMap
     concatMapStrings
     concatMapStringsSep
     concatStringsSep
     elem
-    extendDerivation
     filter
     filterAttrs
     foldl'
@@ -1012,7 +1012,7 @@ let
         ) env';
     in
 
-    extendDerivation validity.handled (
+    checkedDerivation validity.handled (
       {
         # A derivation that always builds successfully and whose runtime
         # dependencies are the original derivations build time dependencies
@@ -1068,7 +1068,7 @@ let
         # should be made available to Nix expressions using the
         # derivation (e.g., in assertions).
         passthru
-    ) (derivation (derivationArg // checkedEnv));
+    ) (derivationArg // checkedEnv);
 
 in
 {
