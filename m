From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nixtamal:_2.4.0_=E2=86=92_3.0.0?=
Date: Sun, 08 Nov 2026 14:34:24 +0000
Message-ID: <584961.patch.2b401aad9788@nixpkgs.nixlore.dev>
In-Reply-To: <584961@nixpkgs.nixlore.dev>
References: <584961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584961/commits/2b401aad978818b05194db6d68438cbde663f39a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixtamal.toast.al/changelog/#3.0.0
---
 pkgs/by-name/ni/nixtamal/package.nix | 93 ++++++++++++++++------------
 1 file changed, 55 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
index 4ef49a9c016a..abeb71700ff2 100644
--- a/pkgs/by-name/ni/nixtamal/package.nix
+++ b/pkgs/by-name/ni/nixtamal/package.nix
@@ -18,74 +18,79 @@
   nix-prefetch-pijul,
   testers,
   nixtamal,
+  withTUI ? ocamlPackages ? console && stdenv.hostPlatform.parsed.cpu.bits >= 64,
 }:
 
-ocamlPackages.buildDunePackage (finalAttrs: {
+let
+  ocPkgs = ocamlPackages.overrideScope (
+    _: prev: {
+      jsont = prev.jsont.override {
+        withBrr = false;
+        withBytesrw = true;
+        withTypegist = false;
+      };
+    }
+  );
+in
+ocPkgs.buildDunePackage (finalAttrs: {
   pname = "nixtamal";
-  version = "2.4.0";
+  version = "3.0.0";
   release_year = 2026;
 
-  minimalOCamlVersion = "5.3";
+  minimalOCamlVersion = "5.4";
 
   src = fetchdarcs {
     url = "https://darcs.toastal.in.th/nixtamal/stable/";
     mirrors = [ "https://smeder.ee/~toastal/nixtamal.darcs" ];
     rev = finalAttrs.version;
-    hash = "sha256-XHIs3CW94++3p2tQlDGYYG9eCmqIyV5ofNuPWEAsElI=";
+    hash = "sha256-CSnmSN8TD0a8TKbJPs0vggh11XMqf9GpKP/Du04a1b8=";
   };
 
-  outputs = [
-    "bin"
-    "data"
-    "doc"
-    "lib"
-    "man"
-    "out"
-  ];
-
   nativeBuildInputs = [
     makeBinaryWrapper
     removeReferencesTo
     installShellFiles
     # Compile-time preprocessing
-    ocamlPackages.ppx_deriving
+    ocPkgs.ppx_deriving
     # Completions
-    ocamlPackages.cmdliner
+    ocPkgs.cmdliner
     # For manpages
     python3Packages.docutils
     python3Packages.pygments
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
 
-  buildInputs = with ocamlPackages; [
+  buildInputs = with ocPkgs; [
     cmdliner
     fmt
   ];
 
-  propagatedBuildInputs = with ocamlPackages; [
-    camomile
-    eio
-    eio_main
-    eio_posix
-    jingoo
-    (jsont.override {
-      withBrr = false;
-      withBytesrw = true;
-      withTypegist = false;
-    })
-    ppx_blob
-    kdl
-    logs
-    saturn
-    stdint
-    xdg
-  ];
+  propagatedBuildInputs =
+    (with ocPkgs; [
+      camomile
+      eio
+      eio_main
+      eio_posix
+      jingoo
+      (jsont.override {
+        withBrr = false;
+        withBytesrw = true;
+        withTypegist = false;
+      })
+      ppx_blob
+      kdl
+      logs
+      saturn
+      stdint
+      xdg
+    ])
+    ++ lib.optional withTUI ocPkgs.console;
 
   nativeCheckInputs = [
     nix
   ];
 
-  checkInputs = with ocamlPackages; [
+  checkInputs = with ocPkgs; [
     alcotest
     ppx_deriving_qcheck
     qcheck
@@ -93,6 +98,19 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     qcheck-core
   ];
 
+  outputs = [
+    "bin"
+    "data"
+    "doc"
+    "lib"
+    "man"
+    "out"
+  ];
+
+  env = {
+    DUNE_CACHE = "disabled";
+  };
+
   postPatch = ''
     substituteInPlace bin/main.ml --subst-var version
     substituteInPlace lib/lock_loader.ml --subst-var release_year
@@ -105,18 +123,17 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
     dune install \
        -j "$NIX_BUILD_CORES" \
-       --cache="disabled" \
        --prefix="$out" \
        --bindir="$bin/bin" \
        --datadir="$data/share" \
        --docdir="$doc/share/doc" \
        --mandir="$man/share/man" \
-       --libdir="$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" \
+       --libdir="$lib/lib/ocaml/${ocPkgs.ocaml.version}/site-lib" \
        nixtamal
 
     cp -r "$src/meta" "$src/ncl" "$data/share"/*/
 
-    for dep in "${ocamlPackages.ocaml}" "${ocamlPackages.camomile}"; do
+    for dep in "${ocPkgs.ocaml}" "${ocPkgs.camomile}"; do
        remove-references-to -t "$dep" "$bin/bin/nixtamal"
     done
 
