From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.cantor: refactor
Date: Tue, 21 Jul 2026 01:23:11 +0000
Message-ID: <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033/commits/d1e64daf748634e182700e6146252c13d15ada36
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/cantor/default.nix | 66 +++++++++++++++++++++++++++++---
 1 file changed, 60 insertions(+), 6 deletions(-)

diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
index 6269359ae178..08783c9f7db5 100644
--- a/pkgs/kde/gear/cantor/default.nix
+++ b/pkgs/kde/gear/cantor/default.nix
@@ -1,18 +1,51 @@
 {
+  lib,
   mkKdeDerivation,
-
   pkg-config,
   shared-mime-info,
+  pcre2,
 
   qtsvg,
   qttools,
   qtwebengine,
 
-  libqalculate,
   libspectre,
-  luajit,
   poppler,
+  texliveSmall, # Override with: cantor.override { texliveSmall = texliveFull; } if you want.
+
+  withQalculate ? true,
+  withR ? true,
+  withPython ? true,
+  withJulia ? true,
+  withLua ? true,
+  withMaxima ? false,
+  withOctave ? false,
+  withScilab ? false,
+  withSage ? false,
+
+  libqalculate,
+  R, # Override with: cantor.override { R = pkgs.rWrapper.override { packages = with pkgs.rPackages; [ ggplot2 ]; }; } if you want.
+  python3, # Override with: cantor.override { python3 = python3.withPackages (ps: with ps; [ matplotlib plotly bokeh ]); }
+  julia, # Override with: cantor.override { julia = julia.withPackages [ "GR" "Plots" "PyPlot" "Gadfly" ]; }
+  luajit,
+  maxima,
+  octave,
+  scilab-bin,
+  sage,
 }:
+let
+  runtimeDeps =
+    lib.optional withMaxima maxima
+    ++ lib.optional withOctave octave
+    ++ lib.optional withScilab scilab-bin
+    ++ lib.optional withSage sage
+    ++ lib.optional withQalculate libqalculate
+    ++ lib.optional withLua luajit
+    ++ lib.optional withJulia julia
+    ++ lib.optional withPython python3
+    ++ lib.optional withR R
+    ++ [ texliveSmall ];
+in
 mkKdeDerivation {
   pname = "cantor";
 
@@ -20,15 +53,36 @@ mkKdeDerivation {
     pkg-config
     shared-mime-info
   ];
+
   extraBuildInputs = [
+    pcre2
     qtsvg
     qttools
     qtwebengine
 
-    libqalculate
     libspectre
-    luajit
     poppler
-    # FIXME: can't find R, Julia - if anyone needs this, feel free to investigate
+  ]
+  ++ lib.optional withQalculate libqalculate
+  ++ lib.optional withLua luajit
+  ++ lib.optional withJulia julia
+  ++ lib.optional withPython python3
+  ++ lib.optional withR R;
+
+  extraCmakeFlags = [
+    "-DCMAKE_EXE_LINKER_FLAGS=-Wl,-rpath-link,${lib.getLib pcre2}/lib"
+  ]
+  ++ lib.optional withR "-DR_EXECUTABLE=${lib.getExe R}"
+  ++ lib.optional withJulia "-DJULIA_EXECUTABLE=${lib.getExe julia}"
+  ++ lib.optional withPython "-DPython3_EXECUTABLE=${lib.getExe python3}"
+  ++ lib.optional withPython "-DPython3_ROOT_DIR=${python3}"
+  ++ lib.optional withPython "-DPython3_FIND_STRATEGY=LOCATION";
+
+  preFixup = lib.optionalString withR ''
+    patchelf --add-rpath "${lib.getLib R}/lib/R/lib" "$out/bin/cantor_rserver"
+  '';
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
   ];
 }
