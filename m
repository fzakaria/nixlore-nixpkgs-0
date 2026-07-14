From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cantor: refactor
Date: Tue, 14 Jul 2026 13:04:52 +0000
Message-ID: <541791.patch.19a4cba5d69e@nixpkgs.nixlore.dev>
In-Reply-To: <541791@nixpkgs.nixlore.dev>
References: <541791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541791/commits/19a4cba5d69e38ea583b800b14b4fe3a60f03c69
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/cantor/default.nix | 62 ++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
index 6269359ae178..2b33eb9fa984 100644
--- a/pkgs/kde/gear/cantor/default.nix
+++ b/pkgs/kde/gear/cantor/default.nix
@@ -1,6 +1,6 @@
 {
+  lib,
   mkKdeDerivation,
-
   pkg-config,
   shared-mime-info,
 
@@ -12,7 +12,47 @@
   libspectre,
   luajit,
   poppler,
+  texliveSmall,
+  R,
+  julia,
+  python3,
+
+  libxslt,
+  glib,
+  lapack,
+  mesa,
+
+  runtimeBackends ? {
+    maxima = false;
+    octave = false;
+    scilab = false;
+    sage = false;
+    lua = false;
+    python = false;
+    R = false;
+  },
+
+  texliveScheme ? texliveSmall,
+  pythonEnv ? python3, # Replace with python3.withPackages
+  rEnv ? R, # Replace with rPackages.rWrapper
+
+  maxima,
+  octave,
+  scilab-bin,
+  sage,
+  lua,
 }:
+let
+  runtimeDeps =
+    lib.optional runtimeBackends.maxima maxima
+    ++ lib.optional runtimeBackends.octave octave
+    ++ lib.optional runtimeBackends.scilab scilab-bin
+    ++ lib.optional runtimeBackends.sage sage
+    ++ lib.optional runtimeBackends.lua lua
+    ++ lib.optional runtimeBackends.python pythonEnv
+    ++ lib.optional runtimeBackends.R rEnv
+    ++ [ texliveScheme ];
+in
 mkKdeDerivation {
   pname = "cantor";
 
@@ -20,6 +60,7 @@ mkKdeDerivation {
     pkg-config
     shared-mime-info
   ];
+
   extraBuildInputs = [
     qtsvg
     qttools
@@ -29,6 +70,23 @@ mkKdeDerivation {
     libspectre
     luajit
     poppler
-    # FIXME: can't find R, Julia - if anyone needs this, feel free to investigate
+
+    R
+    julia
+    python3
+
+    libxslt
+    glib
+    lapack
+    mesa
+  ];
+
+  extraCmakeFlags = [
+    "-DR_EXECUTABLE=${R}/bin/R"
+    "-DJULIA_EXECUTABLE=${julia}/bin/julia"
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
   ];
 }
