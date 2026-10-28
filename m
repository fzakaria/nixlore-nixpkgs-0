From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fstar: 2026.03.24 -> 2026.10.25
Date: Wed, 28 Oct 2026 08:09:10 +0000
Message-ID: <579961.patch.4445220c5a12@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961/commits/4445220c5a1214f8e94b022f129ece763b39c5eb
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the pinned KaRaMeL submodule and the additional OCaml dependencies required by this release.
Add the Z3 4.15.3 and 5.3.0 solver versions distributed upstream; 5.3.0 becomes the default.

https://github.com/FStarLang/FStar/releases/tag/v2026.10.25

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/fs/fstar/package.nix     | 25 +++++++++++++++++++++++--
 pkgs/by-name/fs/fstar/z3/4.15.3.patch | 19 +++++++++++++++++++
 pkgs/by-name/fs/fstar/z3/5.3.0.patch  | 12 ++++++++++++
 pkgs/by-name/fs/fstar/z3/default.nix  |  2 ++
 4 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fs/fstar/z3/4.15.3.patch
 create mode 100644 pkgs/by-name/fs/fstar/z3/5.3.0.patch

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index 5b8612c0bec1..7b528e0b124a 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   nix-update-script,
   ocaml-ng,
+  python3,
   removeReferencesTo,
   util-linux,
   which,
@@ -16,16 +17,23 @@ let
   ocamlPackages = ocaml-ng.ocamlPackages_5_4;
 
   fstarZ3 = callPackage ./z3 { };
+
+  karamelSrc = fetchFromGitHub {
+    owner = "FStarLang";
+    repo = "karamel";
+    rev = "98ffca53b25c8ac50f303dae87c083de65cc1db8";
+    hash = "sha256-SINvlVvn3b0EsHQ92DEqzAiWL307C9RlglvtgysRt2Q=";
+  };
 in
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "fstar";
-  version = "2026.03.24";
+  version = "2026.10.25";
 
   src = fetchFromGitHub {
     owner = "FStarLang";
     repo = "FStar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-b+LQ6X1yHUdBlQp+bA9KbRu6vhB3CwipN7pAxWxR2Nk=";
+    hash = "sha256-AT7CVTGaosh7fdVpB0jgBeaHzz8z+MVi23rOYdltu7o=";
   };
 
   nativeBuildInputs = [
@@ -34,10 +42,14 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     util-linux
     installShellFiles
     makeWrapper
+    python3
     removeReferencesTo
   ];
 
   prePatch = ''
+    cp -r ${karamelSrc}/. karamel
+    chmod -R u+w karamel
+    patchShebangs karamel
     patchShebangs .scripts/*.sh
     patchShebangs ulib/ml/app/ints/mk_int_file.sh
   '';
@@ -48,6 +60,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
   propagatedBuildInputs = with ocamlPackages; [
     batteries
+    ctypes
+    fix
+    num
     menhirLib
     pprint
     ppx_deriving
@@ -56,6 +71,9 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     process
     sedlex
     stdint
+    uucp
+    visitors
+    wasm
     yojson
     zarith
     mtime
@@ -84,6 +102,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     ln -s -t $OCAMLFIND_DESTDIR/ $out/lib/fstar
 
     remove-references-to -t '${ocamlPackages.ocaml}' $out/bin/fstar.exe
+    remove-references-to -t '${ocamlPackages.ocaml}' $out/bin/krml
 
     for binary in $out/bin/*; do
       wrapProgram "$binary" --prefix PATH : "${lib.makeBinPath [ fstarZ3 ]}"
@@ -99,6 +118,8 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     runHook postInstall
   '';
 
+  env.GIT_REV = karamelSrc.rev;
+
   enableParallelBuilding = true;
 
   passthru = {
diff --git a/pkgs/by-name/fs/fstar/z3/4.15.3.patch b/pkgs/by-name/fs/fstar/z3/4.15.3.patch
new file mode 100644
index 000000000000..47dbcbd10f8c
--- /dev/null
+++ b/pkgs/by-name/fs/fstar/z3/4.15.3.patch
@@ -0,0 +1,19 @@
+--- a/z3.pc.cmake.in
++++ b/z3.pc.cmake.in
+@@ -1,13 +1,10 @@
+-prefix=@CMAKE_INSTALL_PREFIX@
+-exec_prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: z3
+ Description: The Z3 Theorem Prover
+ Version: @Z3_VERSION@
+ 
+ Requires:
+-Libs: -L${libdir} -L${sharedlibdir} -lz3
++Libs: -L${libdir} -lz3
+ Cflags: -I${includedir}
diff --git a/pkgs/by-name/fs/fstar/z3/5.3.0.patch b/pkgs/by-name/fs/fstar/z3/5.3.0.patch
new file mode 100644
index 000000000000..f1a2ea12c301
--- /dev/null
+++ b/pkgs/by-name/fs/fstar/z3/5.3.0.patch
@@ -0,0 +1,12 @@
+--- a/z3.pc.cmake.in
++++ b/z3.pc.cmake.in
+@@ -1,7 +1,7 @@
+ prefix=${pcfiledir}/@Z3_PKGCONFIG_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: z3
+ Description: The Z3 Theorem Prover
diff --git a/pkgs/by-name/fs/fstar/z3/default.nix b/pkgs/by-name/fs/fstar/z3/default.nix
index 2c6a36d95791..b72599fb4a97 100644
--- a/pkgs/by-name/fs/fstar/z3/default.nix
+++ b/pkgs/by-name/fs/fstar/z3/default.nix
@@ -49,6 +49,8 @@ let
   solvers = {
     z3_4_8_5 = withLegacyFixes (mkZ3 "4.8.5" "sha256-ytG5O9HczbIVJAiIGZfUXC/MuYH7d7yLApaeTRlKXoc=");
     z3_4_13_3 = mkZ3 "4.13.3" "sha256-odwalnF00SI+sJGHdIIv4KapFcfVVKiQ22HFhXYtSvA=";
+    z3_4_15_3 = mkZ3 "4.15.3" "sha256-Lw037Z0t0ySxkgMXkbjNW5CB4QQLRrrSEBsLJqiomZ4=";
+    z3_5_3_0 = mkZ3 "5.3.0" "sha256-K0KTI8ZpvvYCF9ITxVTbdtqlalFFjtYcyog/Sy1kRV8=";
   };
 in
 stdenvNoCC.mkDerivation {
