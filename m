From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/40] verit: move to by-name
Date: Thu, 21 Aug 2025 16:51:39 +0000
Message-ID: <435614.patch.018cff749ccb@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/018cff749ccb5fe83e65a590b7b3f9882f69807d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/verit/default.nix           | 43 -------------------
 pkgs/by-name/is/isabelle/package.nix          |  6 +--
 pkgs/by-name/ve/verit/package.nix             | 43 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 47 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/verit/default.nix
 create mode 100644 pkgs/by-name/ve/verit/package.nix

diff --git a/pkgs/applications/science/logic/verit/default.nix b/pkgs/applications/science/logic/verit/default.nix
deleted file mode 100644
index df1dc578fc78..000000000000
--- a/pkgs/applications/science/logic/verit/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  gmp,
-  flex,
-  bison,
-}:
-
-stdenv.mkDerivation {
-  pname = "veriT";
-  version = "2021.06.2";
-
-  src = fetchurl {
-    url = "https://verit.loria.fr/download/2021.06.2/verit-2021.06.2-rmx.tar.gz";
-    sha256 = "1yjvvxnsix0rhilc81ycx1s85dymq366c6zh1hwwd8qxp7k1zca2";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    flex
-    bison
-  ];
-  buildInputs = [ gmp ];
-
-  # --disable-static actually enables static linking here...
-  dontDisableStatic = true;
-
-  makeFlags = [ "LEX=${flex}/bin/flex" ];
-
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Open, trustable and efficient SMT-solver";
-    homepage = "https://verit.loria.fr/";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index e9d3ec865eca..21edd614080b 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -8,7 +8,7 @@
   java,
   scala_3,
   polyml,
-  veriT,
+  verit,
   vampire,
   eprover-ho,
   rlwrap,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     polyml
-    veriT
+    verit
     vampire'
     eprover-ho
     net-tools
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs lib/Tools/ bin/
 
     cat >contrib/verit-*/etc/settings <<EOF
-      ISABELLE_VERIT=${veriT}/bin/veriT
+      ISABELLE_VERIT=${verit}/bin/veriT
     EOF
 
     cat >contrib/e-*/etc/settings <<EOF
diff --git a/pkgs/by-name/ve/verit/package.nix b/pkgs/by-name/ve/verit/package.nix
new file mode 100644
index 000000000000..66608bddbc10
--- /dev/null
+++ b/pkgs/by-name/ve/verit/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  autoreconfHook,
+  gmp,
+  flex,
+  bison,
+}:
+
+gccStdenv.mkDerivation {
+  pname = "veriT";
+  version = "2021.06.2";
+
+  src = fetchurl {
+    url = "https://verit.loria.fr/download/2021.06.2/verit-2021.06.2-rmx.tar.gz";
+    sha256 = "1yjvvxnsix0rhilc81ycx1s85dymq366c6zh1hwwd8qxp7k1zca2";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    flex
+    bison
+  ];
+  buildInputs = [ gmp ];
+
+  # --disable-static actually enables static linking here...
+  dontDisableStatic = true;
+
+  makeFlags = [ "LEX=${flex}/bin/flex" ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Open, trustable and efficient SMT-solver";
+    homepage = "https://verit.loria.fr/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c386be4aed3..d966def3c8de 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2133,6 +2133,7 @@ mapAliases {
   ventoy-bin = ventoy; # Added 2023-04-12
   ventoy-bin-full = ventoy-full; # Added 2023-04-12
   verilog = iverilog; # Added 2024-07-12
+  veriT = verit; # Added 2025-08-21
   vieb = throw "'vieb' has been removed as it doesn't satisfy our security criteria for browsers."; # Added 2025-06-25
   ViennaRNA = viennarna; # Added 2023-08-23
   vimHugeX = vim-full; # Added 2022-12-04
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f617a48a2f10..aca6eea8ff3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15099,10 +15099,6 @@ with pkgs;
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
 
-  veriT = callPackage ../applications/science/logic/verit {
-    stdenv = gccStdenv;
-  };
-
   why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
 
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
