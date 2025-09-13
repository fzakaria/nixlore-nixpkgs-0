From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] diagrams-builder: wrap all available backend executables
Date: Sat, 13 Sep 2025 22:50:08 +0000
Message-ID: <442761.patch.29b730a70b02@nixpkgs.nixlore.dev>
In-Reply-To: <442761@nixpkgs.nixlore.dev>
References: <442761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442761/commits/29b730a70b023754f925eb38e3bf1846203c389a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, we no longer need to track what backends we expect to be
enabled which the diagrams-builder wrapper derivation doesn't
control.
---
 .../graphics/diagrams-builder/default.nix     | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
index e7435f5ebd36..132b840c20db 100644
--- a/pkgs/tools/graphics/diagrams-builder/default.nix
+++ b/pkgs/tools/graphics/diagrams-builder/default.nix
@@ -25,18 +25,26 @@ let
   wrappedGhc = ghcWithPackages (self: [ diagrams-builder ] ++ extraPackages self);
   ghc = lib.getExe' wrappedGhc "ghc";
 
-  exeWrapper = backend: ''
-    makeWrapper \
-    "${diagrams-builder}/bin/diagrams-builder-${backend}" "$out/bin/diagrams-builder-${backend}" \
-      --set NIX_GHC ${ghc} \
-      --set NIX_GHC_LIBDIR "$(${ghc} --print-libdir)"
-  '';
-
-  backends = [
+  exeWrapper =
+    backend:
+    let
+      exe = "${diagrams-builder}/bin/diagrams-builder-${backend}";
+    in
+    ''
+      test ! -x "${exe}" || \
+      makeWrapper "${exe}" \
+      "$out/bin/diagrams-builder-${backend}" \
+        --set NIX_GHC ${ghc} \
+        --set NIX_GHC_LIBDIR "$(${ghc} --print-libdir)"
+    '';
+
+  # Needs to match executable, suffix, not flag name
+  allBackends = [
     "svg"
     "ps"
-    # See ../../../development/haskell-modules/configuration-common.nix:/diagrams-builder.=
-    # "cairo"
+    "cairo"
+    "rasterific"
+    "pgf"
   ];
 
 in
@@ -46,7 +54,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildCommand = lib.concatStringsSep "\n" (map exeWrapper backends);
+  buildCommand = lib.concatStringsSep "\n" (map exeWrapper allBackends);
 
   # Will be faster to build the wrapper locally then to fetch it from a binary cache.
   preferLocalBuild = true;
