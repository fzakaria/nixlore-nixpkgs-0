From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: migrate ocamlPackages to by-name
Date: Sun, 22 Feb 2026 01:49:06 +0000
Message-ID: <492916.patch.09d5ec17e5ec@nixpkgs.nixlore.dev>
In-Reply-To: <492916@nixpkgs.nixlore.dev>
References: <492916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492916/commits/09d5ec17e5ec9763800f373aff9d69f3512e816a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/orpie/default.nix      |   37 -
 pkgs/applications/misc/orpie/prefix.patch     |   11 -
 .../instant-messengers/jackline/default.nix   |   62 -
 .../networking/p2p/mldonkey/default.nix       |   73 --
 .../p2p/mldonkey/gettext-0.25.patch           |   14 -
 .../science/logic/abella/default.nix          |   63 -
 .../science/logic/cubicle/default.nix         |   48 -
 .../science/logic/ekrhyper/default.nix        |   33 -
 .../science/logic/leo2/default.nix            |   72 --
 .../science/logic/prooftree/default.nix       |   58 -
 .../science/logic/satallax/default.nix        |  111 --
 .../logic/satallax/fix-declaration-gcc9.patch |   21 -
 .../science/logic/satallax/minisat-fenv.patch |   57 -
 .../science/logic/statverif/default.nix       |   41 -
 .../science/math/glsurf/default.nix           |   79 --
 .../science/misc/megam/default.nix            |   69 --
 .../science/misc/megam/ocaml-3.12.patch       |   12 -
 .../science/misc/megam/ocaml-includes.patch   |   21 -
 .../virtualization/sail-riscv/default.nix     |   45 -
 .../virtualization/virt-top/default.nix       |   61 -
 .../virt-top/gettext-0.25.patch               |   10 -
 pkgs/by-name/ab/abella/package.nix            |   65 +
 pkgs/by-name/ad/advi/package.nix              |   83 ++
 pkgs/by-name/co/coccinelle/package.nix        |   66 +
 pkgs/by-name/co/comby/comby.patch             | 1076 +++++++++++++++++
 pkgs/by-name/co/comby/package.nix             |  120 ++
 pkgs/by-name/cu/cubicle/package.nix           |   50 +
 pkgs/by-name/ek/ekrhyper/package.nix          |   35 +
 pkgs/by-name/gl/glsurf/package.nix            |   80 ++
 pkgs/by-name/ja/jackline/package.nix          |   64 +
 pkgs/by-name/le/leo2/package.nix              |   73 ++
 pkgs/by-name/me/megam/ocaml-3.12.patch        |   12 +
 pkgs/by-name/me/megam/ocaml-includes.patch    |   21 +
 pkgs/by-name/me/megam/package.nix             |   71 ++
 pkgs/by-name/ml/mldonkey/gettext-0.25.patch   |   14 +
 pkgs/by-name/ml/mldonkey/package.nix          |   75 ++
 pkgs/by-name/or/orpie/package.nix             |   39 +
 pkgs/by-name/or/orpie/prefix.patch            |   11 +
 pkgs/by-name/pr/prooftree/package.nix         |   60 +
 pkgs/by-name/rm/rml/package.nix               |   42 +
 pkgs/by-name/sa/sail-riscv/package.nix        |   47 +
 .../sa/satallax/fix-declaration-gcc9.patch    |   21 +
 pkgs/by-name/sa/satallax/minisat-fenv.patch   |   57 +
 pkgs/by-name/sa/satallax/package.nix          |  114 ++
 pkgs/by-name/st/statverif/package.nix         |   43 +
 pkgs/by-name/te/teyjus/package.nix            |   43 +
 pkgs/by-name/vi/virt-top/gettext-0.25.patch   |   10 +
 pkgs/by-name/vi/virt-top/package.nix          |   62 +
 pkgs/by-name/wy/wyrd/package.nix              |   64 +
 pkgs/development/compilers/rml/default.nix    |   40 -
 pkgs/development/compilers/teyjus/default.nix |   40 -
 pkgs/development/tools/comby/comby.patch      | 1076 -----------------
 pkgs/development/tools/comby/default.nix      |  119 --
 .../tools/misc/coccinelle/default.nix         |   64 -
 pkgs/tools/misc/wyrd/default.nix              |   62 -
 pkgs/tools/typesetting/tex/advi/default.nix   |   82 --
 pkgs/top-level/all-packages.nix               |   81 --
 57 files changed, 2518 insertions(+), 2562 deletions(-)
 delete mode 100644 pkgs/applications/misc/orpie/default.nix
 delete mode 100644 pkgs/applications/misc/orpie/prefix.patch
 delete mode 100644 pkgs/applications/networking/instant-messengers/jackline/default.nix
 delete mode 100644 pkgs/applications/networking/p2p/mldonkey/default.nix
 delete mode 100644 pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
 delete mode 100644 pkgs/applications/science/logic/abella/default.nix
 delete mode 100644 pkgs/applications/science/logic/cubicle/default.nix
 delete mode 100644 pkgs/applications/science/logic/ekrhyper/default.nix
 delete mode 100644 pkgs/applications/science/logic/leo2/default.nix
 delete mode 100644 pkgs/applications/science/logic/prooftree/default.nix
 delete mode 100644 pkgs/applications/science/logic/satallax/default.nix
 delete mode 100644 pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
 delete mode 100644 pkgs/applications/science/logic/satallax/minisat-fenv.patch
 delete mode 100644 pkgs/applications/science/logic/statverif/default.nix
 delete mode 100644 pkgs/applications/science/math/glsurf/default.nix
 delete mode 100644 pkgs/applications/science/misc/megam/default.nix
 delete mode 100644 pkgs/applications/science/misc/megam/ocaml-3.12.patch
 delete mode 100644 pkgs/applications/science/misc/megam/ocaml-includes.patch
 delete mode 100644 pkgs/applications/virtualization/sail-riscv/default.nix
 delete mode 100644 pkgs/applications/virtualization/virt-top/default.nix
 delete mode 100644 pkgs/applications/virtualization/virt-top/gettext-0.25.patch
 create mode 100644 pkgs/by-name/ab/abella/package.nix
 create mode 100644 pkgs/by-name/ad/advi/package.nix
 create mode 100644 pkgs/by-name/co/coccinelle/package.nix
 create mode 100644 pkgs/by-name/co/comby/comby.patch
 create mode 100644 pkgs/by-name/co/comby/package.nix
 create mode 100644 pkgs/by-name/cu/cubicle/package.nix
 create mode 100644 pkgs/by-name/ek/ekrhyper/package.nix
 create mode 100644 pkgs/by-name/gl/glsurf/package.nix
 create mode 100644 pkgs/by-name/ja/jackline/package.nix
 create mode 100644 pkgs/by-name/le/leo2/package.nix
 create mode 100644 pkgs/by-name/me/megam/ocaml-3.12.patch
 create mode 100644 pkgs/by-name/me/megam/ocaml-includes.patch
 create mode 100644 pkgs/by-name/me/megam/package.nix
 create mode 100644 pkgs/by-name/ml/mldonkey/gettext-0.25.patch
 create mode 100644 pkgs/by-name/ml/mldonkey/package.nix
 create mode 100644 pkgs/by-name/or/orpie/package.nix
 create mode 100644 pkgs/by-name/or/orpie/prefix.patch
 create mode 100644 pkgs/by-name/pr/prooftree/package.nix
 create mode 100644 pkgs/by-name/rm/rml/package.nix
 create mode 100644 pkgs/by-name/sa/sail-riscv/package.nix
 create mode 100644 pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
 create mode 100644 pkgs/by-name/sa/satallax/minisat-fenv.patch
 create mode 100644 pkgs/by-name/sa/satallax/package.nix
 create mode 100644 pkgs/by-name/st/statverif/package.nix
 create mode 100644 pkgs/by-name/te/teyjus/package.nix
 create mode 100644 pkgs/by-name/vi/virt-top/gettext-0.25.patch
 create mode 100644 pkgs/by-name/vi/virt-top/package.nix
 create mode 100644 pkgs/by-name/wy/wyrd/package.nix
 delete mode 100644 pkgs/development/compilers/rml/default.nix
 delete mode 100644 pkgs/development/compilers/teyjus/default.nix
 delete mode 100644 pkgs/development/tools/comby/comby.patch
 delete mode 100644 pkgs/development/tools/comby/default.nix
 delete mode 100644 pkgs/development/tools/misc/coccinelle/default.nix
 delete mode 100644 pkgs/tools/misc/wyrd/default.nix
 delete mode 100644 pkgs/tools/typesetting/tex/advi/default.nix

diff --git a/pkgs/applications/misc/orpie/default.nix b/pkgs/applications/misc/orpie/default.nix
deleted file mode 100644
index 8c99c0830ca0..000000000000
--- a/pkgs/applications/misc/orpie/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-}:
-
-ocamlPackages.buildDunePackage rec {
-  pname = "orpie";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "pelzlpj";
-    repo = "orpie";
-    tag = "release-${version}";
-    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
-  };
-
-  patches = [ ./prefix.patch ];
-
-  preConfigure = ''
-    substituteInPlace src/orpie/install.ml.in --replace '@prefix@' $out
-  '';
-
-  nativeBuildInputs = [ ocamlPackages.camlp5 ];
-  buildInputs = with ocamlPackages; [
-    curses
-    num
-    gsl
-  ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Curses-based RPN calculator";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ obadz ];
-  };
-}
diff --git a/pkgs/applications/misc/orpie/prefix.patch b/pkgs/applications/misc/orpie/prefix.patch
deleted file mode 100644
index 41e72ca6d616..000000000000
--- a/pkgs/applications/misc/orpie/prefix.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/orpie/dune	2021-10-05 06:09:09.040120000 +0200
-+++ b/src/orpie/dune	2021-10-05 06:10:06.568418512 +0200
-@@ -18,7 +18,7 @@
- ; Support $PREFIX for overriding installation location
- (rule
-   (targets install.ml)
--  (action (run %{project_root}/scripts/compute_prefix subst %{deps} %{targets}))
-+  (action (copy# %{deps} %{targets}))
-   (deps (file install.ml.in)))
- 
- 
diff --git a/pkgs/applications/networking/instant-messengers/jackline/default.nix b/pkgs/applications/networking/instant-messengers/jackline/default.nix
deleted file mode 100644
index 6cff3de031f0..000000000000
--- a/pkgs/applications/networking/instant-messengers/jackline/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-}:
-
-with ocamlPackages;
-
-buildDunePackage {
-  pname = "jackline";
-  version = "unstable-2024-10-21";
-
-  minimalOCamlVersion = "4.13";
-
-  src = fetchFromGitHub {
-    owner = "hannesm";
-    repo = "jackline";
-    rev = "cf6b26e37e37b0b48be9fd2e74fc563375f757f0";
-    hash = "sha256-6QZZ77C1G3x/GOJsUEQMrCatVsyyxNjq36ez/TgeHSY=";
-  };
-
-  postPatch = ''
-    substituteInPlace cli/dune --replace-warn 'notty notty.lwt' 'notty-community.lwt'
-  '';
-
-  nativeBuildInputs = [
-    ppx_sexp_conv
-    ppx_deriving
-  ];
-
-  buildInputs = [
-    erm_xmpp
-    tls
-    tls-lwt
-    mirage-crypto-pk
-    x509
-    domain-name
-    lwt
-    otr
-    astring
-    ptime
-    notty-community
-    sexplib
-    hex
-    uchar
-    uucp
-    uuseg
-    uutf
-    dns-client
-    base64
-    happy-eyeballs-lwt
-    ppx_sexp_conv
-  ];
-
-  meta = {
-    homepage = "https://github.com/hannesm/jackline";
-    description = "Minimalistic secure XMPP client in OCaml";
-    mainProgram = "jackline";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ sternenseemann ];
-  };
-}
diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
deleted file mode 100644
index d32465afcf4a..000000000000
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoconf-archive,
-  ocamlPackages,
-  pkg-config,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mldonkey";
-  version = "3.2.1";
-
-  src = fetchFromGitHub {
-    owner = "ygrek";
-    repo = "mldonkey";
-    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
-  };
-
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace config/Makefile.in \
-      --replace-fail '+camlp4' '${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4'
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    ocamlPackages.camlp4
-    ocamlPackages.findlib
-    ocamlPackages.ocaml
-    pkg-config
-  ];
-
-  buildInputs = [
-    ocamlPackages.num
-    zlib
-  ];
-
-  preAutoreconf = ''
-    cd config
-  '';
-
-  postAutoreconf = ''
-    cd ..
-  '';
-
-  env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -DPROTOTYPES=1";
-  }
-  # https://github.com/ygrek/mldonkey/issues/117
-  // lib.optionalAttrs stdenv.cc.isClang {
-    CXXFLAGS = "-std=c++98";
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-liconv";
-  };
-
-  meta = {
-    description = "Client for many p2p networks, with multiple frontends";
-    homepage = "https://github.com/ygrek/mldonkey";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch b/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
deleted file mode 100644
index 1c4e6381ed54..000000000000
--- a/pkgs/applications/networking/p2p/mldonkey/gettext-0.25.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/config/configure.in b/config/configure.in
-index f2dd838b..e1b5ed47 100644
---- a/config/configure.in
-+++ b/config/configure.in
-@@ -10,6 +10,9 @@ AC_CONFIG_SRCDIR([Makefile.config.in])
- AC_CONFIG_HEADER(config.h)
- AC_CONFIG_MACRO_DIR([m4])
- 
-+AM_GNU_GETTEXT_VERSION([0.25])
-+AM_GNU_GETTEXT([external])
-+
- CONFIGURE_RUN=yes
- CONFIGURE_ARGUMENTS=$ac_configure_args
- echo "Arguments to configure: $CONFIGURE_ARGUMENTS"
diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
deleted file mode 100644
index 9e3592b44445..000000000000
--- a/pkgs/applications/science/logic/abella/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  rsync,
-  ocamlPackages,
-  dune,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "abella";
-  version = "2.0.8";
-
-  src = fetchurl {
-    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    rsync
-    dune
-  ]
-  ++ (with ocamlPackages; [
-    ocaml
-    menhir
-    findlib
-  ]);
-  buildInputs = with ocamlPackages; [
-    cmdliner
-    yojson
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    rsync -av _build/default/src/abella.exe    $out/bin/abella
-
-    mkdir -p $out/share/emacs/site-lisp/abella/
-    rsync -av emacs/    $out/share/emacs/site-lisp/abella/
-
-    mkdir -p $out/share/abella/examples
-    rsync -av examples/ $out/share/abella/examples/
-  '';
-
-  meta = {
-    description = "Interactive theorem prover";
-    mainProgram = "abella";
-    longDescription = ''
-      Abella is an interactive theorem prover based on lambda-tree syntax.
-      This means that Abella is well-suited for reasoning about the meta-theory
-      of programming languages and other logical systems which manipulate
-      objects with binding.
-    '';
-    homepage = "https://abella-prover.org";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      bcdarwin
-      ciil
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/science/logic/cubicle/default.nix b/pkgs/applications/science/logic/cubicle/default.nix
deleted file mode 100644
index 10a0b4044f13..000000000000
--- a/pkgs/applications/science/logic/cubicle/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  which,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cubicle";
-  version = "1.2.0";
-  src = fetchurl {
-    url = "https://github.com/cubicle-model-checker/cubicle/archive/refs/tags/${version}.tar.gz";
-    hash = "sha256-/EtbXpyXqRm0jGcMfGLAEwdr92061edjFys1V7/w6/Y=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    which
-  ]
-  ++ (with ocamlPackages; [
-    findlib
-    ocaml
-  ]);
-
-  buildInputs = with ocamlPackages; [
-    functory
-    num
-  ];
-
-  # https://github.com/cubicle-model-checker/cubicle/issues/1
-  env = {
-    OCAMLC = "ocamlfind ocamlc -package num";
-    OCAMLOPT = "ocamlfind ocamlopt -package num";
-  };
-
-  meta = {
-    description = "Open source model checker for verifying safety properties of array-based systems";
-    mainProgram = "cubicle";
-    homepage = "https://cubicle.lri.fr/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ dwarfmaster ];
-  };
-}
diff --git a/pkgs/applications/science/logic/ekrhyper/default.nix b/pkgs/applications/science/logic/ekrhyper/default.nix
deleted file mode 100644
index f515e5c9f3af..000000000000
--- a/pkgs/applications/science/logic/ekrhyper/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-  perl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ekrhyper";
-  version = "1_4_21022014";
-
-  src = fetchurl {
-    url = "http://userpages.uni-koblenz.de/~bpelzer/ekrhyper/ekrh_${version}.tar.gz";
-    sha256 = "sha256-fEe0DIMGj7wO+79/BZf45kykgyTXpbZJsyFSt31XqpM=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    ocaml
-    perl
-  ];
-  setSourceRoot = "export sourceRoot=$(echo */ekrh/src)";
-  preInstall = "export INSTALLDIR=$out";
-  postInstall = ''for i in "$out/casc"/*; do ln -s "$i" "$out/bin/ekrh-casc-$(basename $i)"; done '';
-
-  meta = {
-    description = "Automated first-order theorem prover";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/science/logic/leo2/default.nix b/pkgs/applications/science/logic/leo2/default.nix
deleted file mode 100644
index 7d478ad0b527..000000000000
--- a/pkgs/applications/science/logic/leo2/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  makeWrapper,
-  eprover,
-  ocaml,
-  camlp4,
-  perl,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "leo2";
-  version = "1.7.0";
-
-  src = fetchurl {
-    url = "https://page.mi.fu-berlin.de/cbenzmueller/leo/leo2_v${version}.tgz";
-    sha256 = "sha256:1b2q7vsz6s9ighypsigqjm1mzjiq3xgnz5id5ssb4rh9zm190r82";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    eprover
-    ocaml
-    camlp4
-    perl
-  ];
-  buildInputs = [ zlib ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/niklasso/minisat/commit/7eb6015313561a2586032574788fcb133eeaa19f.patch";
-      stripLen = 1;
-      extraPrefix = "lib/";
-      sha256 = "sha256:01ln7hi6nvvkqkhn9hciqizizz5qspvqffgksvgmzn9x7kdd9pnh";
-    })
-  ];
-
-  preConfigure = ''
-    cd src
-    patchShebangs configure
-    substituteInPlace Makefile.pre \
-      --replace '+camlp4' "${camlp4}/lib/ocaml/${ocaml.version}/site-lib/camlp4"
-  '';
-
-  buildFlags = [ "opt" ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-reserved-user-defined-literal";
-
-  preInstall = "mkdir -p $out/bin";
-
-  postInstall = ''
-    mkdir -p "$out/etc"
-    echo -e "e = ${eprover}/bin/eprover\\nepclextract = ${eprover}/bin/epclextract" > "$out/etc/leoatprc"
-
-    wrapProgram $out/bin/leo \
-      --add-flags "--atprc $out/etc/leoatprc"
-  '';
-
-  meta = {
-    description = "High-performance typed higher order prover";
-    mainProgram = "leo";
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.bsd3;
-    homepage = "http://www.leoprover.org/";
-  };
-}
diff --git a/pkgs/applications/science/logic/prooftree/default.nix b/pkgs/applications/science/logic/prooftree/default.nix
deleted file mode 100644
index e396aa977968..000000000000
--- a/pkgs/applications/science/logic/prooftree/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  ncurses,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "prooftree";
-  version = "0.14";
-
-  src = fetchurl {
-    url = "https://askra.de/software/prooftree/releases/prooftree-${version}.tar.gz";
-    sha256 = "sha256-nekV2UnjibOk4h0jZ1jV7W5pE/hXWb3fUoLTJb3Jzc0=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ (with ocamlPackages; [
-    ocaml
-    findlib
-    camlp5
-  ]);
-  buildInputs = [ ncurses ] ++ (with ocamlPackages; [ lablgtk ]);
-
-  prefixKey = "--prefix ";
-
-  meta = {
-    description = "Program for proof-tree visualization";
-    mainProgram = "prooftree";
-    longDescription = ''
-      Prooftree is a program for proof-tree visualization during interactive
-      proof development in a theorem prover. It is currently being developed
-      for Coq and Proof General. Prooftree helps against getting lost between
-      different subgoals in interactive proof development. It clearly shows
-      where the current subgoal comes from and thus helps in developing the
-      right plan for solving it.
-
-      Prooftree uses different colors for the already proven subgoals, the
-      current branch in the proof and the still open subgoals. Sequent texts
-      are not displayed in the proof tree itself, but they are shown as a
-      tool-tip when the mouse rests over a sequent symbol. Long proof commands
-      are abbreviated in the tree display, but show up in full length as
-      tool-tip. Both, sequents and proof commands, can be shown in the display
-      below the tree (on single click) or in a separate window (on double or
-      shift-click).
-    '';
-    homepage = "http://askra.de/software/prooftree";
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.jwiegley ];
-    license = lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/applications/science/logic/satallax/default.nix b/pkgs/applications/science/logic/satallax/default.nix
deleted file mode 100644
index 0c149fdb5be1..000000000000
--- a/pkgs/applications/science/logic/satallax/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-  zlib,
-  which,
-  eprover,
-  makeWrapper,
-  coq,
-}:
-stdenv.mkDerivation rec {
-  pname = "satallax";
-  version = "2.7";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    ocaml
-    which
-    eprover
-    coq
-  ];
-  buildInputs = [ zlib ];
-
-  src = fetchurl {
-    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/${pname}-${version}.tar.gz";
-    sha256 = "1kvxn8mc35igk4vigi5cp7w3wpxk2z3bgwllfm4n3h2jfs0vkpib";
-  };
-
-  patches = [
-    # GCC9 doesn't allow default value in friend declaration.
-    ./fix-declaration-gcc9.patch
-  ];
-
-  prePatch = ''
-    patch -p1 -i ${./minisat-fenv.patch} -d minisat
-  '';
-
-  preConfigure = ''
-    mkdir fake-tools
-    echo "echo 'Nix-build-host.localdomain'" > fake-tools/hostname
-    chmod a+x fake-tools/hostname
-    export PATH="$PATH:$PWD/fake-tools"
-
-    (
-      cd picosat-*
-      ./configure
-      make
-    )
-    export PATH="$PATH:$PWD/libexec/satallax"
-
-    mkdir -p "$out/libexec/satallax"
-    cp picosat-*/picosat picosat-*/picomus "$out/libexec/satallax"
-
-    (
-      cd minisat
-      export MROOT=$PWD
-      cd core
-      make
-      cd ../simp
-      make
-    )
-  '';
-
-  # error: invalid suffix on literal; C++11 requires a space between literal and identifier
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-reserved-user-defined-literal";
-
-  installPhase = ''
-    mkdir -p "$out/share/doc/satallax" "$out/bin" "$out/lib" "$out/lib/satallax"
-    cp bin/satallax.opt "$out/bin/satallax"
-    wrapProgram "$out/bin/satallax" \
-      --suffix PATH : "${
-        lib.makeBinPath [
-          coq
-          eprover
-        ]
-      }:$out/libexec/satallax" \
-      --add-flags "-M" --add-flags "$out/lib/satallax/modes"
-
-    cp LICENSE README "$out/share/doc/satallax"
-
-    cp bin/*.so "$out/lib"
-
-    cp -r modes "$out/lib/satallax/"
-    cp -r problems "$out/lib/satallax/"
-    cp -r coq* "$out/lib/satallax/"
-  '';
-
-  doCheck = stdenv.hostPlatform.isLinux;
-
-  checkPhase = ''
-    runHook preCheck
-    if bash ./test | grep ERROR; then
-      echo "Tests failed"
-      exit 1
-    fi
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Automated theorem prover for higher-order logic";
-    mainProgram = "satallax";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    downloadPage = "http://www.ps.uni-saarland.de/~cebrown/satallax/downloads.php";
-    homepage = "http://www.ps.uni-saarland.de/~cebrown/satallax/index.php";
-  };
-}
diff --git a/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch b/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
deleted file mode 100644
index 1933fc25c4da..000000000000
--- a/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git i/minisat/core/SolverTypes.h w/minisat/core/SolverTypes.h
---- i/minisat/core/SolverTypes.h
-+++ w/minisat/core/SolverTypes.h
-@@ -47,7 +47,7 @@ struct Lit {
-     int     x;
- 
-     // Use this as a constructor:
--    friend Lit mkLit(Var var, bool sign = false);
-+    friend Lit mkLit(Var var, bool sign);
- 
-     bool operator == (Lit p) const { return x == p.x; }
-     bool operator != (Lit p) const { return x != p.x; }
-@@ -55,7 +55,7 @@ struct Lit {
- };
- 
- 
--inline  Lit  mkLit     (Var var, bool sign) { Lit p; p.x = var + var + (int)sign; return p; }
-+inline  Lit  mkLit     (Var var, bool sign = false) { Lit p; p.x = var + var + (int)sign; return p; }
- inline  Lit  operator ~(Lit p)              { Lit q; q.x = p.x ^ 1; return q; }
- inline  Lit  operator ^(Lit p, bool b)      { Lit q; q.x = p.x ^ (unsigned int)b; return q; }
- inline  bool sign      (Lit p)              { return p.x & 1; }
diff --git a/pkgs/applications/science/logic/satallax/minisat-fenv.patch b/pkgs/applications/science/logic/satallax/minisat-fenv.patch
deleted file mode 100644
index 31e481bd6696..000000000000
--- a/pkgs/applications/science/logic/satallax/minisat-fenv.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git a/core/Main.cc b/core/Main.cc
-index 2b0d97b..9ba985d 100644
---- a/core/Main.cc
-+++ b/core/Main.cc
-@@ -77,9 +77,13 @@ int main(int argc, char** argv)
-         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
-         // printf("This is MiniSat 2.0 beta\n");
-         
--#if defined(__linux__)
--        fpu_control_t oldcw, newcw;
--        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
-+#if defined(__linux__) && defined(__x86_64__)
-+        fenv_t fenv;
-+
-+        fegetenv(&fenv);
-+        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
-+        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
-+        fesetenv(&fenv);
-         printf("WARNING: for repeatability, setting FPU to use double precision\n");
- #endif
-         // Extra options:
-diff --git a/simp/Main.cc b/simp/Main.cc
-index 2804d7f..7fbdb33 100644
---- a/simp/Main.cc
-+++ b/simp/Main.cc
-@@ -78,9 +78,13 @@ int main(int argc, char** argv)
-         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
-         // printf("This is MiniSat 2.0 beta\n");
-         
--#if defined(__linux__)
--        fpu_control_t oldcw, newcw;
--        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
-+#if defined(__linux__) && defined(__x86_64__)
-+        fenv_t fenv;
-+
-+        fegetenv(&fenv);
-+        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
-+        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
-+        fesetenv(&fenv);
-         printf("WARNING: for repeatability, setting FPU to use double precision\n");
- #endif
-         // Extra options:
-diff --git a/utils/System.h b/utils/System.h
-index 1758192..840bee5 100644
---- a/utils/System.h
-+++ b/utils/System.h
-@@ -21,8 +21,8 @@ OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWA
- #ifndef Minisat_System_h
- #define Minisat_System_h
- 
--#if defined(__linux__)
--#include <fpu_control.h>
-+#if defined(__linux__) && defined(__x86_64__)
-+#include <fenv.h>
- #endif
- 
- #include "mtl/IntTypes.h"
diff --git a/pkgs/applications/science/logic/statverif/default.nix b/pkgs/applications/science/logic/statverif/default.nix
deleted file mode 100644
index 6e6090ffaa14..000000000000
--- a/pkgs/applications/science/logic/statverif/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "statverif";
-  version = "1.86pl4";
-
-  src = fetchurl {
-    url = "http://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${version}.tar.gz";
-    sha256 = "163vdcixs764jj8xa08w80qm4kcijf7xj911yp8jvz6pi1q5g13i";
-  };
-
-  pf-patch = fetchurl {
-    url = "http://markryan.eu/research/statverif/files/proverif-${version}-statverif-2657ab4.patch";
-    sha256 = "113jjhi1qkcggbsmbw8fa9ln8vs7vy2r288szks7rn0jjn0wxmbw";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ ocaml ];
-
-  patchPhase = "patch -p1 < ${pf-patch}";
-  buildPhase = "./build";
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ./proverif      $out/bin/statverif
-    cp ./proveriftotex $out/bin/statveriftotex
-  '';
-
-  meta = {
-    description = "Verification of stateful processes (via Proverif)";
-    homepage = "https://markryan.eu/research/statverif/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-}
diff --git a/pkgs/applications/science/math/glsurf/default.nix b/pkgs/applications/science/math/glsurf/default.nix
deleted file mode 100644
index 88c278dfd627..000000000000
--- a/pkgs/applications/science/math/glsurf/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocamlPackages,
-  makeWrapper,
-  libGLU,
-  libGL,
-  libglut,
-  mpfr,
-  gmp,
-  pkgsHostTarget,
-}:
-
-let
-  inherit (pkgsHostTarget.targetPackages.stdenv) cc;
-in
-
-stdenv.mkDerivation rec {
-  pname = "glsurf";
-  version = "3.3.1";
-
-  src = fetchurl {
-    url = "https://raffalli.eu/~christophe/glsurf/glsurf-${version}.tar.gz";
-    sha256 = "0w8xxfnw2snflz8wdr2ca9f5g91w5vbyp1hwlx1v7vg83d4bwqs7";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ (with ocamlPackages; [
-    ocaml
-    findlib
-  ]);
-
-  buildInputs = [
-    libglut
-    libGL
-    libGLU
-    mpfr
-    gmp
-  ]
-  ++ (with ocamlPackages; [
-    camlp4
-    lablgl
-    camlimages
-    num
-  ]);
-
-  postPatch = ''
-    for f in callbacks*/Makefile; do
-      substituteInPlace "$f" --replace-warn "+camlp4" \
-        "${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4"
-    done
-
-    # Fatal error: exception Sys_error("Mutex.unlock: Operation not permitted")
-    sed -i "/gl_started/d" src/draw.ml* src/main.ml
-
-    # Compatibility with camlimages ≥ 5.0.5
-    substituteInPlace src/Makefile --replace-warn camlimages.all_formats camlimages.core
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/doc/glsurf
-    cp ./src/glsurf.opt $out/bin/glsurf
-    cp ./doc/doc.pdf $out/share/doc/glsurf
-    cp -r ./examples $out/share/doc/glsurf
-
-    wrapProgram "$out/bin/glsurf" --set CC "${cc}/bin/${cc.targetPrefix}cc"
-  '';
-
-  meta = {
-    homepage = "https://raffalli.eu/~christophe/glsurf/";
-    description = "Program to draw implicit surfaces and curves";
-    mainProgram = "glsurf";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
deleted file mode 100644
index 614b4935a644..000000000000
--- a/pkgs/applications/science/misc/megam/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-  ncurses,
-}:
-
-stdenv.mkDerivation {
-  pname = "megam";
-  version = "0.92";
-
-  src = fetchurl {
-    url = "http://hal3.name/megam/megam_src.tgz";
-    sha256 = "dc0e9f59ff8513449fe3bd40b260141f89c88a4edf6ddc8b8a394c758e49724e";
-  };
-
-  patches = [
-    ./ocaml-includes.patch
-    ./ocaml-3.12.patch
-  ];
-
-  postPatch = ''
-    # Deprecated in ocaml 3.10 https://github.com/ocaml/ocaml/commit/f6190f3d0c49c5220d443ee8d03ca5072d68aa87
-    # Deprecated in ocaml 3.08 https://github.com/ocaml/ocaml/commit/0c7aecb88dc696f66f49f3bed54a037361a26b8d
-    substituteInPlace fastdot_c.c --replace copy_double caml_copy_double --replace Bigarray_val Caml_ba_array_val --replace caml_bigarray caml_ba_array
-    # They were already deprecated in 3.12 https://v2.ocaml.org/releases/3.12/htmlman/libref/Array.html
-    substituteInPlace abffs.ml main.ml --replace create_matrix make_matrix
-    substituteInPlace intHashtbl.ml --replace Array.create Array.make
-  '';
-  strictDeps = true;
-
-  nativeBuildInputs = [ ocaml ];
-
-  buildInputs = [ ncurses ];
-
-  makeFlags = [
-    "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
-    ("WITHBIGARRAY=" + lib.optionalString (lib.versionOlder ocaml.version "4.08.0") "bigarray.cma")
-    "all"
-    "opt"
-  ];
-
-  # see https://bugzilla.redhat.com/show_bug.cgi?id=435559
-  dontStrip = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 megam $out/bin/megam
-    install -Dm755 megam.opt $out/bin/megam.opt
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "MEGA Model Optimization Package";
-    longDescription = ''
-      The software here is an implementation of maximum likelihood and maximum a
-      posterior optimization of the parameters of these models. The algorithms
-      used are much more efficient than the iterative scaling techniques used in
-      almost every other maxent package out there.
-    '';
-    homepage = "http://www.umiacs.umd.edu/~hal/megam";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ leixb ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/science/misc/megam/ocaml-3.12.patch b/pkgs/applications/science/misc/megam/ocaml-3.12.patch
deleted file mode 100644
index 8265acf6e4a7..000000000000
--- a/pkgs/applications/science/misc/megam/ocaml-3.12.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
---- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
-+++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
-@@ -59,7 +59,7 @@
- 
- WITHUNIX =unix.cma -cclib -lunix
- 
--WITHSTR =str.cma -cclib -lstr
-+WITHSTR =str.cma -cclib -lcamlstr
- 
- WITHBIGARRAY =bigarray.cma -cclib -lbigarray
- 
diff --git a/pkgs/applications/science/misc/megam/ocaml-includes.patch b/pkgs/applications/science/misc/megam/ocaml-includes.patch
deleted file mode 100644
index d4f38949b4d3..000000000000
--- a/pkgs/applications/science/misc/megam/ocaml-includes.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
---- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
-+++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
-@@ -41,7 +41,7 @@
- #
- # The Caml compilers. #
- # You may fix here the path to access the Caml compiler on your machine
--CAMLC = ocamlc -g
-+CAMLC = ocamlc -g $(WITHCLIBS)
- CAMLOPT = ocamlopt -unsafe -ccopt -O4 -ccopt -ffast-math -inline 99999 
- CAMLDEP = ocamldep
- CAMLLEX = ocamllex
-@@ -70,7 +70,7 @@
- WITHDBM =dbm.cma -cclib -lmldbm -cclib -lndbm
- 
- #WITHCLIBS =-I /usr/lib/ocaml/3.09.2/caml
--WITHCLIBS =-I /usr/lib/ocaml/caml
-+WITHCLIBS =-I $(CAML_INCLUDES) -I +unix -I +str
- 
- ################ End of user's variables #####################
- 
diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
deleted file mode 100644
index c44d674fa7e4..000000000000
--- a/pkgs/applications/virtualization/sail-riscv/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  cmake,
-  gmp,
-  pkg-config,
-  sail,
-  ninja,
-  z3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sail-riscv";
-  version = "0.8";
-
-  src = fetchFromGitHub {
-    owner = "riscv";
-    repo = "sail-riscv";
-    rev = version;
-    hash = "sha256-50ATe3DQcdyNOqP85mEMyEwxzpBOplzRN9ulaJNo9zo=";
-  };
-
-  nativeBuildInputs = [
-    z3
-    cmake
-    pkg-config
-    ninja
-    sail
-  ];
-  buildInputs = [
-    gmp
-  ];
-  strictDeps = true;
-
-  # sail-riscv 0.8 fails to install without compressed_changelog
-  ninjaFlags = [ "compressed_changelog" ];
-
-  meta = {
-    homepage = "https://github.com/riscv/sail-riscv";
-    description = "Formal specification of the RISC-V architecture, written in Sail";
-    maintainers = [ ];
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
deleted file mode 100644
index 57fe22216e59..000000000000
--- a/pkgs/applications/virtualization/virt-top/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  ocamlPackages,
-  autoreconfHook,
-  libxml2,
-  pkg-config,
-  getopt,
-  gettext,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "virt-top";
-  version = "1.1.2";
-
-  src = fetchgit {
-    url = "git://git.annexia.org/virt-top.git";
-    rev = "v${version}";
-    hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
-  };
-
-  patches = [
-    ./gettext-0.25.patch
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    getopt
-    ocamlPackages.ocaml
-    ocamlPackages.findlib
-  ];
-  buildInputs =
-    with ocamlPackages;
-    [
-      ocamlPackages.ocaml
-      calendar
-      curses
-      gettext-stub
-      ocaml_libvirt
-    ]
-    ++ [ libxml2 ];
-
-  postPatch = ''
-    substituteInPlace ocaml-dep.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
-    substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
-    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
-  '';
-
-  meta = {
-    description = "Top-like utility for showing stats of virtualized domains";
-    homepage = "https://people.redhat.com/~rjones/virt-top/";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "virt-top";
-  };
-}
diff --git a/pkgs/applications/virtualization/virt-top/gettext-0.25.patch b/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
deleted file mode 100644
index 476dbf7d722c..000000000000
--- a/pkgs/applications/virtualization/virt-top/gettext-0.25.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/configure.ac.orig	2025-08-23 01:41:53
-+++ b/configure.ac	2025-08-23 01:42:14
-@@ -123,6 +123,7 @@
- 
- dnl Check for gettext.
- AM_GNU_GETTEXT([external])
-+AM_GNU_GETTEXT_VERSION([0.25])
- 
- dnl Write gettext modules for the programs.
- dnl http://www.le-gall.net/sylvain+violaine/documentation/ocaml-gettext/html/reference-manual/ch03s04.html
diff --git a/pkgs/by-name/ab/abella/package.nix b/pkgs/by-name/ab/abella/package.nix
new file mode 100644
index 000000000000..2498e2386f43
--- /dev/null
+++ b/pkgs/by-name/ab/abella/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rsync,
+  ocaml-ng,
+  dune,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_12;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "abella";
+  version = "2.0.8";
+
+  src = fetchurl {
+    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    rsync
+    dune
+  ]
+  ++ (with ocamlPackages; [
+    ocaml
+    menhir
+    findlib
+  ]);
+  buildInputs = with ocamlPackages; [
+    cmdliner
+    yojson
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    rsync -av _build/default/src/abella.exe    $out/bin/abella
+
+    mkdir -p $out/share/emacs/site-lisp/abella/
+    rsync -av emacs/    $out/share/emacs/site-lisp/abella/
+
+    mkdir -p $out/share/abella/examples
+    rsync -av examples/ $out/share/abella/examples/
+  '';
+
+  meta = {
+    description = "Interactive theorem prover";
+    mainProgram = "abella";
+    longDescription = ''
+      Abella is an interactive theorem prover based on lambda-tree syntax.
+      This means that Abella is well-suited for reasoning about the meta-theory
+      of programming languages and other logical systems which manipulate
+      objects with binding.
+    '';
+    homepage = "https://abella-prover.org";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      bcdarwin
+      ciil
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ad/advi/package.nix b/pkgs/by-name/ad/advi/package.nix
new file mode 100644
index 000000000000..de0514c2f24e
--- /dev/null
+++ b/pkgs/by-name/ad/advi/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchurl,
+  lib,
+  makeWrapper,
+  writeShellScriptBin,
+  ghostscriptX,
+  ocaml-ng,
+  texliveMedium,
+  which,
+}:
+
+let
+  # simplified fake-opam edited from tweag's opam-nix
+  fake-opam = writeShellScriptBin "opam" ''
+    case "$1 $2" in
+      "config var")
+        case "$3" in
+          man) echo "$out/share/man";;
+          etc) echo "$out/etc";;
+          doc) echo "$out/share/doc";;
+          share) echo "$out/share";;
+          prefix) echo "$out";;
+          *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
+        esac;;
+      *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
+    esac
+  '';
+
+  # texlive currently does not symlink kpsexpand
+  kpsexpand = writeShellScriptBin "kpsexpand" ''
+    exec kpsetool -v
+  '';
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "advi";
+  version = "2.0.0";
+
+  minimalOCamlVersion = "4.11";
+
+  src = fetchurl {
+    url = "http://advi.inria.fr/advi-${version}.tar.gz";
+    hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
+      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
+    substituteInPlace ./src/discover.sh \
+      --replace 'gs_path=$(which gs)' 'gs_path=${ghostscriptX}/bin/gs'
+  '';
+
+  duneVersion = "3";
+
+  nativeBuildInputs = [
+    fake-opam
+    kpsexpand
+    makeWrapper
+    texliveMedium
+    which
+  ];
+  buildInputs = with ocamlPackages; [
+    camlimages
+    ghostscriptX
+    graphics
+  ];
+
+  # install additional files (such as man pages)
+  preInstall = ''
+    make install
+  '';
+
+  # TODO: redirect /share/advi/tex/latex to tex output compatible with texlive.combine
+  # (requires patching check() in advi-latex-files)
+
+  meta = {
+    homepage = "http://advi.inria.fr/";
+    description = "Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.xworld21 ];
+  };
+}
diff --git a/pkgs/by-name/co/coccinelle/package.nix b/pkgs/by-name/co/coccinelle/package.nix
new file mode 100644
index 000000000000..ba901030bb0c
--- /dev/null
+++ b/pkgs/by-name/co/coccinelle/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+  pkg-config,
+  autoreconfHook,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coccinelle";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    repo = "coccinelle";
+    rev = finalAttrs.version;
+    owner = "coccinelle";
+    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [
+    autoreconfHook
+    pkg-config
+    ocaml
+    findlib
+    menhir
+  ];
+
+  buildInputs = with ocamlPackages; [
+    ocaml_pcre
+    parmap
+    pyml
+    stdcompat
+  ];
+
+  strictDeps = true;
+
+  postPatch = ''
+    # Ensure dependencies from Nixpkgs are picked up.
+    rm -rf bundles/
+  '';
+
+  meta = {
+    description = "Program to apply semantic patches to C code";
+    longDescription = ''
+      Coccinelle is a program matching and transformation engine which
+      provides the language SmPL (Semantic Patch Language) for
+      specifying desired matches and transformations in C code.
+      Coccinelle was initially targeted towards performing collateral
+      evolutions in Linux.  Such evolutions comprise the changes that
+      are needed in client code in response to evolutions in library
+      APIs, and may include modifications such as renaming a function,
+      adding a function argument whose value is somehow
+      context-dependent, and reorganizing a data structure.  Beyond
+      collateral evolutions, Coccinelle is successfully used (by us
+      and others) for finding and fixing bugs in systems code.
+    '';
+
+    homepage = "https://coccinelle.gitlabpages.inria.fr/website/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+  };
+})
diff --git a/pkgs/by-name/co/comby/comby.patch b/pkgs/by-name/co/comby/comby.patch
new file mode 100644
index 000000000000..b780560093d4
--- /dev/null
+++ b/pkgs/by-name/co/comby/comby.patch
@@ -0,0 +1,1076 @@
+diff --git a/comby-kernel.opam b/comby-kernel.opam
+index 9db7cc5..83e6e7b 100644
+--- a/comby-kernel.opam
++++ b/comby-kernel.opam
+@@ -20,7 +20,7 @@ build: [
+ depends: [
+   "dune" {>= "2.8.0"}
+   "ocaml" {>= "4.08.1"}
+-  "core_kernel"
++  "core-kernel" {>= "v0.16.0"}
+   "mparser" {>= "1.3"}
+   "mparser-pcre"
+   "ppx_deriving"
+diff --git a/comby-semantic.opam b/comby-semantic.opam
+index 88563f6..fbbc122 100644
+--- a/comby-semantic.opam
++++ b/comby-semantic.opam
+@@ -20,7 +20,7 @@ build: [
+ depends: [
+   "dune" {>= "2.8.0"}
+   "ocaml" {>= "4.08.1"}
+-  "core_kernel"
++  "core_kernel" {>= "v0.15.0"}
+   "ppx_deriving"
+   "lwt"
+   "cohttp"
+diff --git a/comby.opam b/comby.opam
+index 9e5d96b..d5be316 100644
+--- a/comby.opam
++++ b/comby.opam
+@@ -31,7 +31,7 @@ depends: [
+   "cohttp-lwt-unix"
+   "comby-kernel" {= "1.7.0"}
+   "comby-semantic" {= "1.7.0"}
+-  "core"
++  "core" {>= "v0.16.0"}
+   "hack_parallel" {arch != "arm32" & arch != "arm64"}
+   "lwt"
+   "lwt_react"
+diff --git a/lib/app/configuration/command_configuration.ml b/lib/app/configuration/command_configuration.ml
+index 75c3107..29826a9 100644
+--- a/lib/app/configuration/command_configuration.ml
++++ b/lib/app/configuration/command_configuration.ml
+@@ -1,7 +1,7 @@
+ open Core
+ open Camlzip
+ 
+-open Polymorphic_compare
++open Poly
+ 
+ open Comby_kernel
+ 
+@@ -16,21 +16,21 @@ type 'a next =
+ 
+ let fold_directory ?(sorted=false) root ~init ~f =
+   let rec aux acc absolute_path depth =
+-    if Sys.is_file absolute_path = `Yes then
++    if Sys_unix.is_file absolute_path = `Yes then
+       match f acc ~depth ~absolute_path ~is_file:true with
+       | Continue acc
+       | Skip acc -> acc
+-    else if Sys.is_directory absolute_path = `Yes then
++    else if Sys_unix.is_directory absolute_path = `Yes then
+       match f acc ~depth ~absolute_path ~is_file:false with
+       | Skip acc -> acc
+       | Continue acc ->
+         let dir_contents =
+           if Option.is_some (Sys.getenv "COMBY_TEST") || sorted then
+-            Sys.ls_dir absolute_path
++            Sys_unix.ls_dir absolute_path
+             |> List.sort ~compare:String.compare
+             |> List.rev
+           else
+-            Sys.ls_dir absolute_path
++            Sys_unix.ls_dir absolute_path
+         in
+         List.fold dir_contents ~init:acc ~f:(fun acc subdir ->
+             aux acc (Filename.concat absolute_path subdir) (depth + 1))
+@@ -50,8 +50,8 @@ let parse_source_directories
+   let exact_file_paths, file_patterns =
+     List.partition_map file_filters ~f:(fun path ->
+         let is_exact path =
+-          (String.contains path '/' && Sys.is_file path = `Yes)
+-          || (Sys.is_file ("." ^/ path) = `Yes) (* See if it matches something in the current directory *)
++          (String.contains path '/' && Sys_unix.is_file path = `Yes)
++          || (Sys_unix.is_file ("." ^/ path) = `Yes) (* See if it matches something in the current directory *)
+         in
+         if is_exact path then Either.First path else Either.Second path)
+   in
+@@ -167,8 +167,8 @@ let parse_templates ?metasyntax ?(warn_for_missing_file_in_dir = false) paths =
+   let f acc ~depth:_ ~absolute_path ~is_file =
+     let is_leaf_directory absolute_path =
+       not is_file &&
+-      Sys.ls_dir absolute_path
+-      |> List.for_all ~f:(fun path -> Sys.is_directory (absolute_path ^/ path) = `No)
++      Sys_unix.ls_dir absolute_path
++      |> List.for_all ~f:(fun path -> Sys_unix.is_directory (absolute_path ^/ path) = `No)
+     in
+     if is_leaf_directory absolute_path then
+       match parse_directory absolute_path with
+@@ -178,7 +178,7 @@ let parse_templates ?metasyntax ?(warn_for_missing_file_in_dir = false) paths =
+       Continue acc
+   in
+   List.concat_map paths ~f:(fun path ->
+-      if Sys.is_directory path = `Yes then
++      if Sys_unix.is_directory path = `Yes then
+         fold_directory path ~sorted:true ~init:[] ~f
+       else
+         parse_toml ?metasyntax path)
+@@ -428,7 +428,7 @@ let parse_metasyntax metasyntax_path =
+   match metasyntax_path with
+   | None -> Matchers.Metasyntax.default_metasyntax
+   | Some metasyntax_path ->
+-    match Sys.file_exists metasyntax_path with
++    match Sys_unix.file_exists metasyntax_path with
+     | `No | `Unknown ->
+       Format.eprintf "Could not open file: %s@." metasyntax_path;
+       exit 1
+@@ -477,14 +477,14 @@ let emit_errors { input_options; output_options; _ } =
+     ; Option.is_some input_options.directory_depth
+       && Option.value_exn (input_options.directory_depth) < 0
+     , "-depth must be 0 or greater."
+-    ; Sys.is_directory input_options.target_directory = `No
++    ; Sys_unix.is_directory input_options.target_directory = `No
+     , "Directory specified with -d or -directory is not a directory."
+     ; output_options.json_only_diff && not output_options.json_lines
+     , "-json-only-diff can only be supplied with -json-lines."
+     ; (Option.is_some output_options.chunk_matches) && Option.is_some input_options.zip_file
+     , "chunk-matches output format is not supported for zip files."
+     ; Option.is_some output_options.interactive_review &&
+-      (not (String.equal input_options.target_directory (Sys.getcwd ())))
++      (not (String.equal input_options.target_directory (Sys_unix.getcwd ())))
+     , "Please remove the -d option and `cd` to the directory where you want to \
+        review from. The -review, -editor, or -default-no options should only be run \
+        at the root directory of the project files to patch."
+@@ -492,11 +492,11 @@ let emit_errors { input_options; output_options; _ } =
+          match input_options.templates with
+          | Some inputs ->
+            List.find_map inputs ~f:(fun input ->
+-               if Sys.is_file input = `Yes then
++               if Sys_unix.is_file input = `Yes then
+                  (match Toml.Parser.from_filename input with
+                   | `Error (s, _) -> Some s
+                   | _ -> None)
+-               else if not (Sys.is_directory input = `Yes) then
++               else if not (Sys_unix.is_directory input = `Yes) then
+                  Some (Format.sprintf "Directory %S specified with -templates is not a directory." input)
+                else
+                  None)
+@@ -611,7 +611,7 @@ let filter_zip_entries file_filters exclude_directory_prefix exclude_file_prefix
+ 
+ let syntax custom_matcher_path =
+   match
+-    Sys.file_exists custom_matcher_path with
++    Sys_unix.file_exists custom_matcher_path with
+   | `No | `Unknown ->
+     Format.eprintf "Could not open file: %s@." custom_matcher_path;
+     exit 1
+@@ -795,7 +795,7 @@ let create
+     | Directory ->
+       let target_directory =
+         if target_directory = "." then
+-          Filename.realpath target_directory
++          Filename_unix.realpath target_directory
+         else
+           target_directory
+       in
+diff --git a/lib/app/configuration/dune b/lib/app/configuration/dune
+index e0f9748..e417cfe 100644
+--- a/lib/app/configuration/dune
++++ b/lib/app/configuration/dune
+@@ -1,6 +1,21 @@
+ (library
+-  (name configuration)
+-  (public_name comby.configuration)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_deriving.show ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
+-  (libraries comby-kernel comby-semantic comby.patdiff comby.camlzip core yojson ppx_deriving_yojson toml lwt lwt.unix tar tar-unix))
++ (name configuration)
++ (public_name comby.configuration)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving.show ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
++ (libraries
++  comby-kernel
++  comby-semantic
++  comby.patdiff
++  comby.camlzip
++  core
++  core_unix.sys_unix
++  yojson
++  ppx_deriving_yojson
++  toml
++  lwt
++  lwt.unix
++  tar
++  tar-unix))
+diff --git a/lib/app/configuration/external_semantic.ml b/lib/app/configuration/external_semantic.ml
+index bdc7051..ac69b1b 100644
+--- a/lib/app/configuration/external_semantic.ml
++++ b/lib/app/configuration/external_semantic.ml
+@@ -2,13 +2,10 @@ open Core_kernel
+ 
+ open Comby_semantic
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ let lsif_hover ~name:_ ~filepath ~line ~column =
+-  String.chop_prefix_if_exists filepath ~prefix:(Sys.getcwd ()) |> fun filepath_relative_root ->
++  String.chop_prefix_if_exists filepath ~prefix:(Sys_unix.getcwd ()) |> fun filepath_relative_root ->
+   if debug then Format.printf "File relative root: %s@." filepath;
+   if debug then Format.printf "Querying type at %d::%d@." line column;
+   let context =
+diff --git a/lib/app/dune b/lib/app/dune
+index 2ed553c..a91f826 100644
+--- a/lib/app/dune
++++ b/lib/app/dune
+@@ -1,9 +1,8 @@
+ (library
+-  (name comby)
+-  (public_name comby)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
+-  (libraries 
+-   core 
+-   comby-kernel
+-   comby.pipeline))
++ (name comby)
++ (public_name comby)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
++ (libraries core comby-kernel comby.pipeline))
+diff --git a/lib/app/interactive/dune b/lib/app/interactive/dune
+index 815aff5..63c1757 100644
+--- a/lib/app/interactive/dune
++++ b/lib/app/interactive/dune
+@@ -1,5 +1,12 @@
+ (library
+-  (name interactive)
+-  (public_name comby.interactive)
+-  (preprocess (pps ppx_sexp_conv))
+-  (libraries comby-kernel comby.configuration core shell.filename_extended lwt lwt.unix))
++ (name interactive)
++ (public_name comby.interactive)
++ (preprocess
++  (pps ppx_sexp_conv))
++ (libraries
++  comby-kernel
++  comby.configuration
++  core
++  shell.filename_extended
++  lwt
++  lwt.unix))
+diff --git a/lib/app/interactive/interactive.ml b/lib/app/interactive/interactive.ml
+index d4bf200..b27105a 100644
+--- a/lib/app/interactive/interactive.ml
++++ b/lib/app/interactive/interactive.ml
+@@ -1,5 +1,6 @@
+ open Core
+ open Lwt
++module Unix = Core_unix
+ 
+ open Configuration
+ 
+@@ -37,6 +38,7 @@ module Diff = struct
+           ~big_enough:line_big_enough
+           ~prev
+           ~next
++          ()
+       | Some prog ->
+         let compare x y =
+           let cmd = sprintf "%s %S %S" prog x y in
+@@ -52,7 +54,7 @@ module Diff = struct
+             let compare = compare
+           end)
+         in
+-        P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next
++        P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next ()
+     in
+     match float_tolerance with
+     | None -> hunks
+diff --git a/lib/app/pipeline/dune b/lib/app/pipeline/dune
+index 3369b9e..e6ec880 100644
+--- a/lib/app/pipeline/dune
++++ b/lib/app/pipeline/dune
+@@ -1,11 +1,23 @@
+ (library
+-  (name pipeline)
+-  (public_name comby.pipeline)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_sexp_conv ppx_deriving_yojson))
+-  (libraries comby-kernel comby.statistics comby.configuration comby.interactive comby.camlzip core core.uuid yojson ppx_deriving_yojson parany
+-    (select parallel_hack.ml from
+-      (hack_parallel -> parallel_hack.available.ml)
+-      (!hack_parallel -> parallel_hack.parany_fallback.ml)) 
+-  ))
+-
++ (name pipeline)
++ (public_name comby.pipeline)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_sexp_conv ppx_deriving_yojson))
++ (libraries
++  comby-kernel
++  comby.statistics
++  comby.configuration
++  comby.interactive
++  comby.camlzip
++  core
++  core_unix.uuid
++  yojson
++  ppx_deriving_yojson
++  parany
++  (select
++   parallel_hack.ml
++   from
++   (hack_parallel -> parallel_hack.available.ml)
++   (!hack_parallel -> parallel_hack.parany_fallback.ml))))
+diff --git a/lib/app/pipeline/parallel_hack.available.ml b/lib/app/pipeline/parallel_hack.available.ml
+index a901eea..ad33070 100644
+--- a/lib/app/pipeline/parallel_hack.available.ml
++++ b/lib/app/pipeline/parallel_hack.available.ml
+@@ -1,4 +1,5 @@
+ open Core
++module Unix = Core_unix
+ 
+ open Hack_parallel
+ 
+diff --git a/lib/app/statistics/dune b/lib/app/statistics/dune
+index b14d5b1..12aff7f 100644
+--- a/lib/app/statistics/dune
++++ b/lib/app/statistics/dune
+@@ -1,6 +1,8 @@
+ (library
+-  (name statistics)
+-  (public_name comby.statistics)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_deriving_yojson))
+-  (libraries yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
++ (name statistics)
++ (public_name comby.statistics)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving_yojson))
++ (libraries yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
+diff --git a/lib/app/vendored/patdiff/kernel/src/dune b/lib/app/vendored/patdiff/kernel/src/dune
+index 7a6353d..b79cba2 100644
+--- a/lib/app/vendored/patdiff/kernel/src/dune
++++ b/lib/app/vendored/patdiff/kernel/src/dune
+@@ -1,3 +1,6 @@
+-(library (name patdiff_kernel) (public_name comby.patdiff_kernel)
++(library
++ (name patdiff_kernel)
++ (public_name comby.patdiff_kernel)
+  (libraries core_kernel.composition_infix core_kernel patience_diff re)
+- (preprocess (pps ppx_jane)))
++ (preprocess
++  (pps ppx_jane)))
+diff --git a/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml b/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
+index 4e064fb..dca77b2 100644
+--- a/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
++++ b/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
+@@ -287,7 +287,7 @@ end = struct
+           ~running_step:(fun (car, pos) cadr ->
+             match car, cadr with
+             | Same car_lines, Same cadr_lines ->
+-              Skip (Same (Array.concat [ car_lines; cadr_lines ]), pos)
++              Skip {state = (Same (Array.concat [ car_lines; cadr_lines ]), pos)}
+             | Unified _, _ | _, Unified _ ->
+               raise_s
+                 [%message
+@@ -296,7 +296,7 @@ end = struct
+                     (cadr : string Range.t)]
+             | (Prev _ | Next _ | Replace _), (Prev _ | Next _ | Replace _)
+             | Same _, (Prev _ | Next _ | Replace _)
+-            | (Prev _ | Next _ | Replace _), Same _ -> Yield ((car, pos), (cadr, Middle)))
++            | (Prev _ | Next _ | Replace _), Same _ -> Yield {value = (car, pos); state = (cadr, Middle)})
+           ~inner_finished:(fun (last, pos) ->
+             match last, pos with
+             | Unified _, _ ->
+@@ -308,7 +308,7 @@ end = struct
+               Some (last, End))
+           ~finishing_step:(function
+             | None -> Done
+-            | Some result -> Yield (result, None))
++            | Some result -> Yield {value = result; state = None})
+     ;;
+ 
+     include struct
+@@ -448,7 +448,7 @@ end = struct
+         ~init:{ prev_start; next_start; ranges = [] }
+         ~running_step:(fun t drop_or_keep ->
+           match (drop_or_keep : Drop_or_keep.t) with
+-          | Keep range -> Skip { t with ranges = range :: t.ranges }
++          | Keep range -> Skip {state = { t with ranges = range :: t.ranges }}
+           | Drop n ->
+             let hunk = to_hunk t in
+             let t =
+@@ -457,11 +457,11 @@ end = struct
+               ; ranges = []
+               }
+             in
+-            if List.is_empty (Hunk.ranges hunk) then Skip t else Yield (hunk, t))
++            if List.is_empty (Hunk.ranges hunk) then Skip {state = t} else Yield {value = hunk; state = t})
+         ~inner_finished:(fun t -> if List.is_empty t.ranges then None else Some t)
+         ~finishing_step:(function
+           | None -> Done
+-          | Some t -> Yield (to_hunk t, None))
++          | Some t -> Yield {value = to_hunk t; state = None})
+     ;;
+   end
+ 
+diff --git a/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml b/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
+index 4f53a0b..88ee0e3 100644
+--- a/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
++++ b/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
+@@ -138,6 +138,7 @@ module Make (Output_impls : Output_impls) = struct
+       ~big_enough:line_big_enough
+       ~prev
+       ~next
++      ()
+   ;;
+ 
+   type word_or_newline =
+@@ -345,6 +346,7 @@ module Make (Output_impls : Output_impls) = struct
+       ~big_enough:word_big_enough
+       ~prev:prev_pieces
+       ~next:next_pieces
++      ()
+   ;;
+ 
+   let ranges_are_just_whitespace (ranges : _ Patience_diff.Range.t list) =
+diff --git a/lib/app/vendored/patdiff/lib/src/compare_core.ml b/lib/app/vendored/patdiff/lib/src/compare_core.ml
+index fafb201..8b40d09 100644
+--- a/lib/app/vendored/patdiff/lib/src/compare_core.ml
++++ b/lib/app/vendored/patdiff/lib/src/compare_core.ml
+@@ -1,5 +1,6 @@
+ open! Core
+ open! Import
++module Unix = Core_unix
+ 
+ let lines_of_contents contents =
+   let lines = Array.of_list (String.split_lines contents) in
+@@ -100,6 +101,7 @@ let compare_lines (config : Configuration.t) ?prev_diff ?next_diff ~prev ~next (
+         ~big_enough:line_big_enough
+         ~prev
+         ~next
++        ()
+     | Some prog ->
+       let compare x y =
+         let cmd = sprintf "%s %S %S" prog x y in
+@@ -116,7 +118,7 @@ let compare_lines (config : Configuration.t) ?prev_diff ?next_diff ~prev ~next (
+           let compare = compare
+         end)
+       in
+-      P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next
++      P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next ()
+   in
+   let hunks =
+     match config.float_tolerance with
+@@ -361,7 +363,7 @@ let rec diff_dirs_internal (config : Configuration.t) ~prev_dir ~next_dir ~file_
+       | None -> Fn.const true
+       | Some file_filter -> file_filter
+     in
+-    Sys.ls_dir (File_name.real_name_exn dir)
++    Sys_unix.ls_dir (File_name.real_name_exn dir)
+     |> List.filter ~f:(fun x ->
+       let x = File_name.real_name_exn dir ^/ x in
+       match Unix.stat x with
+diff --git a/lib/app/vendored/patdiff/lib/src/compare_core.mli b/lib/app/vendored/patdiff/lib/src/compare_core.mli
+index e919512..caa8dcb 100644
+--- a/lib/app/vendored/patdiff/lib/src/compare_core.mli
++++ b/lib/app/vendored/patdiff/lib/src/compare_core.mli
+@@ -1,5 +1,6 @@
+ open! Core
+ open! Import
++module Unix = Core_unix
+ 
+ val diff_files
+   :  Configuration.t
+diff --git a/lib/app/vendored/patdiff/lib/src/configuration.ml b/lib/app/vendored/patdiff/lib/src/configuration.ml
+index 6879daa..7d59706 100644
+--- a/lib/app/vendored/patdiff/lib/src/configuration.ml
++++ b/lib/app/vendored/patdiff/lib/src/configuration.ml
+@@ -481,7 +481,7 @@ let rec load_exn' ~set config_file =
+        | Error _another_exn -> raise exn
+        | Ok c ->
+          (let new_file = config_file ^ ".new" in
+-          match Sys.file_exists new_file with
++          match Sys_unix.file_exists new_file with
+           | `Yes | `Unknown -> ()
+           | `No ->
+             (try Sexp.save_hum new_file (On_disk.V1.sexp_of_t c) with
+@@ -564,7 +564,7 @@ let get_config ?filename () =
+       (* ~/.patdiff exists *)
+       Option.bind (Sys.getenv "HOME") ~f:(fun home ->
+         let f = home ^/ ".patdiff" in
+-        match Sys.file_exists f with
++        match Sys_unix.file_exists f with
+         | `Yes -> Some f
+         | `No | `Unknown -> None)
+   in
+diff --git a/lib/app/vendored/patdiff/lib/src/dune b/lib/app/vendored/patdiff/lib/src/dune
+index 007acad..b6a0f80 100644
+--- a/lib/app/vendored/patdiff/lib/src/dune
++++ b/lib/app/vendored/patdiff/lib/src/dune
+@@ -1,4 +1,13 @@
+-(library (name patdiff) (public_name comby.patdiff)
+- (libraries core_kernel.composition_infix core core.linux_ext comby.patdiff_kernel
++(library
++ (name patdiff)
++ (public_name comby.patdiff)
++ (libraries
++  core_kernel.composition_infix
++  core
++  core_unix
++  core_unix.linux_ext
++  core_unix.sys_unix
++  comby.patdiff_kernel
+   patience_diff)
+- (preprocess (pps ppx_jane)))
++ (preprocess
++  (pps ppx_jane)))
+diff --git a/lib/app/vendored/patdiff/lib/src/html_output.ml b/lib/app/vendored/patdiff/lib/src/html_output.ml
+index 3d08f91..93ae8af 100644
+--- a/lib/app/vendored/patdiff/lib/src/html_output.ml
++++ b/lib/app/vendored/patdiff/lib/src/html_output.ml
+@@ -1,5 +1,6 @@
+ open! Core
+ open! Import
++module Unix = Core_unix
+ 
+ include Patdiff_kernel.Html_output.Private.Make (struct
+     let mtime file =
+diff --git a/lib/kernel/match/dune b/lib/kernel/match/dune
+index 03b120a..4d48b61 100644
+--- a/lib/kernel/match/dune
++++ b/lib/kernel/match/dune
+@@ -1,6 +1,12 @@
+ (library
+-  (name match)
+-  (public_name comby-kernel.match)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_deriving.eq ppx_sexp_conv ppx_deriving_yojson))
+-  (libraries core_kernel yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
++ (name match)
++ (public_name comby-kernel.match)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving.eq ppx_sexp_conv ppx_deriving_yojson))
++ (libraries
++  core_kernel
++  yojson
++  ppx_deriving_yojson
++  ppx_deriving_yojson.runtime))
+diff --git a/lib/kernel/matchers/alpha.ml b/lib/kernel/matchers/alpha.ml
+index d6116f7..7d16171 100644
+--- a/lib/kernel/matchers/alpha.ml
++++ b/lib/kernel/matchers/alpha.ml
+@@ -13,20 +13,11 @@ module R = MakeRegexp(Regexp)
+ let configuration_ref = ref (Configuration.create ())
+ let weaken_delimiter_hole_matching = false
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+-let debug_hole =
+-  match Sys.getenv "DEBUG_COMBY_HOLE" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug_hole = Sys.getenv "DEBUG_COMBY_HOLE" |> Option.is_some
+ 
+-let debug_position =
+-  match Sys.getenv "DEBUG_COMBY_POS" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug_position = Sys.getenv "DEBUG_COMBY_POS" |> Option.is_some
+ 
+ let f _ = return Types.Unit
+ 
+@@ -147,7 +138,7 @@ module Make (Lang : Types.Language.S) (Meta : Types.Metasyntax.S) (Ext : Types.E
+         ]
+       >>= fun _ -> f Types.Unit
+ 
+-    let sequence_chain (plist : ('c, Match.t) parser sexp_list) : ('c, Match.t) parser =
++    let sequence_chain (plist : ('c, Match.t) parser list) : ('c, Match.t) parser =
+       List.fold plist ~init:(return Types.Unit) ~f:(>>)
+ 
+     let with_debug_matcher s tag =
+@@ -745,7 +736,7 @@ module Make (Lang : Types.Language.S) (Meta : Types.Metasyntax.S) (Ext : Types.E
+     let hole_parser ?at_depth sort dimension =
+       let open Types.Hole in
+       let hole_parser =
+-        let open Polymorphic_compare in
++        let open Poly in
+         List.fold ~init:[] hole_parsers ~f:(fun acc (sort', parser) -> if sort' = sort then parser::acc else acc)
+       in
+       let skip_signal hole = skip (string "_signal_hole") |>> fun () -> Types.Hole hole in
+diff --git a/lib/kernel/matchers/dune b/lib/kernel/matchers/dune
+index 12ed326..4625458 100644
+--- a/lib/kernel/matchers/dune
++++ b/lib/kernel/matchers/dune
+@@ -1,6 +1,18 @@
+ (library
+-  (name matchers)
+-  (public_name comby-kernel.matchers)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_here ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
+-  (libraries comby-kernel.replacement comby-kernel.parsers comby-kernel.match comby-kernel.vangstrom core_kernel mparser mparser-pcre re yojson ppx_deriving_yojson))
++ (name matchers)
++ (public_name comby-kernel.matchers)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_here ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
++ (libraries
++  comby-kernel.replacement
++  comby-kernel.parsers
++  comby-kernel.match
++  comby-kernel.vangstrom
++  core_kernel
++  mparser
++  mparser-pcre
++  re
++  yojson
++  ppx_deriving_yojson))
+diff --git a/lib/kernel/matchers/evaluate.ml b/lib/kernel/matchers/evaluate.ml
+index 9ea71a0..4f63ab6 100644
+--- a/lib/kernel/matchers/evaluate.ml
++++ b/lib/kernel/matchers/evaluate.ml
+@@ -3,10 +3,7 @@ open Core_kernel
+ open Match
+ open Types.Ast
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ type result = bool * Match.environment option
+ 
+@@ -102,7 +99,7 @@ let apply
+           |> Option.some
+       in
+       List.find_map cases ~f:(fun (template, case_expression) -> evaluate template case_expression)
+-      |> Option.value_map ~f:ident ~default:(false, Some env)
++      |> Option.value_map ~f:Fn.id ~default:(false, Some env)
+ 
+     (* rewrite ... { ... } *)
+     | Rewrite (Template t, (match_template, rewrite_template)) ->
+diff --git a/lib/kernel/matchers/omega.ml b/lib/kernel/matchers/omega.ml
+index 61cc69a..3445307 100644
+--- a/lib/kernel/matchers/omega.ml
++++ b/lib/kernel/matchers/omega.ml
+@@ -32,15 +32,9 @@ let push_source_ref : string ref = ref ""
+ 
+ let filepath_ref : string option ref = ref None
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+-let rewrite =
+-  match Sys.getenv "REWRITE" with
+-  | exception Not_found -> false
+-  | _ -> true
++let rewrite = Sys.getenv "REWRITE" |> Option.is_some
+ 
+ let actual = Buffer.create 10
+ 
+@@ -540,7 +534,7 @@ module Make (Language : Types.Language.S) (Meta : Metasyntax.S) (Ext : External.
+ 
+     let hole_parser sort dimension : (production * 'a) t t =
+       let hole_parser = (* This must be fold, can't be find *)
+-        let open Polymorphic_compare in
++        let open Poly in
+         List.fold ~init:[] Template.Matching.hole_parsers ~f:(fun acc (sort', parser) ->
+             if sort' = sort then parser::acc else acc)
+       in
+diff --git a/lib/kernel/matchers/preprocess.ml b/lib/kernel/matchers/preprocess.ml
+index 84f3ed0..b6d10e7 100644
+--- a/lib/kernel/matchers/preprocess.ml
++++ b/lib/kernel/matchers/preprocess.ml
+@@ -1,9 +1,6 @@
+ open Core_kernel
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ let append_rule (module Parser : Types.Rule.S) rule parent_rule =
+   let open Option in
+diff --git a/lib/kernel/matchers/regexp.ml b/lib/kernel/matchers/regexp.ml
+index ef0bd59..906820b 100644
+--- a/lib/kernel/matchers/regexp.ml
++++ b/lib/kernel/matchers/regexp.ml
+@@ -3,7 +3,7 @@ open Vangstrom
+ let debug =
+   match Sys.getenv "DEBUG_COMBY" with
+   | exception Not_found -> false
+-  | _ -> true
++  | (_ : string) -> true
+ 
+ module type Regexp_engine_intf = sig
+   type t
+diff --git a/lib/kernel/matchers/rewrite.ml b/lib/kernel/matchers/rewrite.ml
+index 32c4740..545cba5 100644
+--- a/lib/kernel/matchers/rewrite.ml
++++ b/lib/kernel/matchers/rewrite.ml
+@@ -4,10 +4,7 @@ open Core_kernel
+ open Match
+ open Replacement
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ let counter =
+   let uuid_for_id_counter = ref 0 in
+@@ -46,24 +43,24 @@ let parse_first_label ?(metasyntax = Metasyntax.default_metasyntax) template =
+   in
+   parse_string ~consume:All parser template
+   |> function
+-  | Ok label -> List.find_map label ~f:ident
++  | Ok label -> List.find_map label ~f:Fn.id
+   | Error _ -> None
+ 
+ let substitute_fresh
+     ?(metasyntax = Metasyntax.default_metasyntax)
+     ?(fresh = counter)
+     template =
+-  let label_table = String.Table.create () in
++  let label_table = Hashtbl.create (module String) in
+   let template_ref = ref template in
+   let current_label_ref = ref (parse_first_label ~metasyntax !template_ref) in
+   while Option.is_some !current_label_ref do
+     let label = Option.value_exn !current_label_ref in
+     let id =
+-      match String.Table.find label_table label with
++      match Hashtbl.find label_table label with
+       | Some id -> id
+       | None ->
+         let id = fresh () in
+-        if String.(label <> "") then String.Table.add_exn label_table ~key:label ~data:id;
++        if String.(label <> "") then Hashtbl.add_exn label_table ~key:label ~data:id;
+         id
+     in
+     let left, right = replacement_sentinel metasyntax in
+diff --git a/lib/kernel/matchers/template.ml b/lib/kernel/matchers/template.ml
+index 423a07f..136236c 100644
+--- a/lib/kernel/matchers/template.ml
++++ b/lib/kernel/matchers/template.ml
+@@ -4,10 +4,7 @@ open Core_kernel
+ open Match
+ open Types.Template
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ module Make (Metasyntax : Types.Metasyntax.S) (External : Types.External.S) : Types.Template.S = struct
+ 
+diff --git a/lib/kernel/parsers/dune b/lib/kernel/parsers/dune
+index 28b020c..0cc1fa5 100644
+--- a/lib/kernel/parsers/dune
++++ b/lib/kernel/parsers/dune
+@@ -1,6 +1,8 @@
+ (library
+-  (name parsers)
+-  (public_name comby-kernel.parsers)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_sexp_conv))
+-  (libraries core_kernel comby-kernel.vangstrom mparser))
++ (name parsers)
++ (public_name comby-kernel.parsers)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_sexp_conv))
++ (libraries core_kernel comby-kernel.vangstrom mparser))
+diff --git a/lib/kernel/replacement/dune b/lib/kernel/replacement/dune
+index 3e62de6..485b716 100644
+--- a/lib/kernel/replacement/dune
++++ b/lib/kernel/replacement/dune
+@@ -1,6 +1,13 @@
+ (library
+-  (name replacement)
+-  (public_name comby-kernel.replacement)
+-  (instrumentation (backend bisect_ppx))
+-  (preprocess (pps ppx_deriving_yojson))
+-  (libraries comby-kernel.match core_kernel yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
++ (name replacement)
++ (public_name comby-kernel.replacement)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving_yojson))
++ (libraries
++  comby-kernel.match
++  core_kernel
++  yojson
++  ppx_deriving_yojson
++  ppx_deriving_yojson.runtime))
+diff --git a/lib/semantic/dune b/lib/semantic/dune
+index 9a244d3..186a2ed 100644
+--- a/lib/semantic/dune
++++ b/lib/semantic/dune
+@@ -1,11 +1,8 @@
+ (library
+-   (name comby_semantic)
+-   (public_name comby-semantic)
+-   (instrumentation (backend bisect_ppx))
+-   (preprocess (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
+-   (libraries
+-      core_kernel
+-      lwt
+-      cohttp
+-      cohttp-lwt-unix
+-      yojson))
++ (name comby_semantic)
++ (public_name comby-semantic)
++ (instrumentation
++  (backend bisect_ppx))
++ (preprocess
++  (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
++ (libraries core_kernel lwt cohttp cohttp-lwt-unix yojson))
+diff --git a/lib/semantic/lsif.ml b/lib/semantic/lsif.ml
+index 49747bc..d6b3e19 100644
+--- a/lib/semantic/lsif.ml
++++ b/lib/semantic/lsif.ml
+@@ -3,10 +3,7 @@ open Lwt
+ open Cohttp
+ open Cohttp_lwt_unix
+ 
+-let debug =
+-  match Sys.getenv "DEBUG_COMBY" with
+-  | exception Not_found -> false
+-  | _ -> true
++let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
+ 
+ module Formatting = struct
+   type t =
+diff --git a/src/dune b/src/dune
+index 444a5a3..f006195 100644
+--- a/src/dune
++++ b/src/dune
+@@ -1,10 +1,17 @@
+ (executables
+- (libraries comby core ppx_deriving_yojson ppx_deriving_yojson.runtime
+-    (select if_hack_parallel.ml from
+-      (hack_parallel -> if_hack_parallel.available.ml)
+-      (!hack_parallel -> if_hack_parallel.unavailable.ml))
+- )
+- (preprocess (pps ppx_deriving_yojson ppx_let ppx_deriving.show ppx_sexp_conv))
++ (libraries
++  comby
++  core
++  core_unix.command_unix
++  ppx_deriving_yojson
++  ppx_deriving_yojson.runtime
++  (select
++   if_hack_parallel.ml
++   from
++   (hack_parallel -> if_hack_parallel.available.ml)
++   (!hack_parallel -> if_hack_parallel.unavailable.ml)))
++ (preprocess
++  (pps ppx_deriving_yojson ppx_let ppx_deriving.show ppx_sexp_conv))
+  (modules main if_hack_parallel)
+  (modes byte exe)
+  (names main))
+@@ -20,4 +27,5 @@
+ (install
+  (package comby)
+  (section bin)
+- (files (main.exe as comby)))
++ (files
++  (main.exe as comby)))
+diff --git a/src/main.ml b/src/main.ml
+index 1def81d..79af76b 100644
+--- a/src/main.ml
++++ b/src/main.ml
+@@ -1,4 +1,5 @@
+ open Core
++module Unix = Core_unix
+ open Command.Let_syntax
+ 
+ open Comby_kernel
+@@ -47,7 +48,7 @@ let substitute_environment_only_and_exit metasyntax_path anonymous_arguments jso
+     match metasyntax_path with
+     | None -> Matchers.Metasyntax.default_metasyntax
+     | Some metasyntax_path ->
+-      match Sys.file_exists metasyntax_path with
++      match Sys_unix.file_exists metasyntax_path with
+       | `No | `Unknown ->
+         Format.eprintf "Could not open file: %s@." metasyntax_path;
+         exit 1
+@@ -95,7 +96,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
+     and verbose = flag "verbose" no_arg ~doc:(Format.sprintf "Log to %s" verbose_out_file)
+     and rule = flag "rule" (optional_with_default "where true" string) ~doc:"rule Apply rules to matches."
+     and match_timeout = flag "timeout" (optional_with_default 3 int) ~doc:"seconds Set match timeout on a source. Default: 3 seconds"
+-    and target_directory = flag "directory" ~aliases:["d"] (optional_with_default (Sys.getcwd ()) string) ~doc:(Format.sprintf "path Run recursively on files in a directory relative to the root. Default is current directory: %s" @@ Sys.getcwd ())
++    and target_directory = flag "directory" ~aliases:["d"] (optional_with_default (Sys_unix.getcwd ()) string) ~doc:(Format.sprintf "path Run recursively on files in a directory relative to the root. Default is current directory: %s" @@ Sys_unix.getcwd ())
+     and directory_depth = flag "depth" (optional int) ~doc:"n Depth to recursively descend into directories"
+     and templates = flag "templates" ~aliases:["config"; "configuration"] (optional (Arg_type.comma_separated string)) ~doc:"paths CSV of directories containing templates, or TOML configuration files"
+     and file_filters = flag "extensions" ~aliases:["e"; "file-extensions"; "f"] (optional (Arg_type.comma_separated string)) ~doc:"extensions Comma-separated extensions to include, like \".go\" or \".c,.h\". It is just a file suffix, so you can use it to filter file names like \"main.go\". The extension will be used to infer a matcher, unless -custom-matcher or -matcher is specified"
+@@ -147,7 +148,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
+       | l ->
+         List.map l ~f:(fun pattern ->
+             if String.contains pattern '/' then
+-              match Filename.realpath pattern with
++              match Filename_unix.realpath pattern with
+               | exception Unix.Unix_error _ ->
+                 Format.eprintf
+                   "No such file or directory: %s. Comby interprets \
+@@ -204,7 +205,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
+     let omega = omega || omega_env in
+     let fast_offset_conversion_env = Option.is_some @@ Sys.getenv "FAST_OFFSET_CONVERSION_COMBY" in
+     let fast_offset_conversion = fast_offset_conversion_env || fast_offset_conversion in
+-    let arch = Unix.Utsname.machine (Core.Unix.uname ()) in
++    let arch = Unix.Utsname.machine (Unix.uname ()) in
+     let compute_mode = match sequential, parany, arch with
+       | true, _, _ -> `Sequential
+       | _, true, _
+@@ -304,7 +305,7 @@ let parse_comby_dot_file () =
+ 
+ let () =
+   If_hack_parallel.check_entry_point ();
+-  Command.run default_command ~version:"1.8.1" ~extend:(fun _ ->
+-      match Sys.file_exists ".comby" with
++  Command_unix.run default_command ~version:"1.8.1" ~extend:(fun _ ->
++      match Sys_unix.file_exists ".comby" with
+       | `Yes -> parse_comby_dot_file ()
+       | _ -> [])
+diff --git a/test/alpha/dune b/test/alpha/dune
+index d7e5532..020677c 100644
+--- a/test/alpha/dune
++++ b/test/alpha/dune
+@@ -1,17 +1,14 @@
+ (library
+  (name alpha_test_integration)
+  (package comby)
+- (modules
+-  test_special_matcher_cases
+-  test_substring_disabled)
++ (modules test_special_matcher_cases test_substring_disabled)
+  (inline_tests)
+- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
+- (libraries
+-  comby
+-  cohttp-lwt-unix
+-  core
+-  camlzip))
++ (preprocess
++  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
++ (libraries comby cohttp-lwt-unix core camlzip))
+ 
+ (alias
+-(name runtest)
+-(deps (source_tree example) (source_tree example/src/.ignore-me)))
++ (name runtest)
++ (deps
++  (source_tree example)
++  (source_tree example/src/.ignore-me)))
+diff --git a/test/common/dune b/test/common/dune
+index 6851f2e..bc3c055 100644
+--- a/test/common/dune
++++ b/test/common/dune
+@@ -36,16 +36,14 @@
+   test_regex_holes
+   test_template_constraints
+   test_custom_metasyntax
+-  test_rewrite_attributes
+-  )
++  test_rewrite_attributes)
+  (inline_tests)
+- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
+- (libraries
+-  comby
+-  cohttp-lwt-unix
+-  core
+-  camlzip))
++ (preprocess
++  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
++ (libraries comby cohttp-lwt-unix core camlzip))
+ 
+ (alias
+-(name runtest)
+-(deps (source_tree example) (source_tree example/src/.ignore-me)))
++ (name runtest)
++ (deps
++  (source_tree example)
++  (source_tree example/src/.ignore-me)))
+diff --git a/test/common/test_cli.ml b/test/common/test_cli.ml
+index 3606367..d5d0c0b 100644
+--- a/test/common/test_cli.ml
++++ b/test/common/test_cli.ml
+@@ -1,7 +1,10 @@
+ open Core
+ open Camlzip
+ 
++module Filename = Filename_unix
++module Sys = Sys_unix
+ module Time = Core_kernel.Time_ns.Span
++module Unix = Core_unix
+ 
+ let binary_path = "../../../../comby"
+ 
+diff --git a/test/common/test_cli_helper.ml b/test/common/test_cli_helper.ml
+index 5791ee6..18372ae 100644
+--- a/test/common/test_cli_helper.ml
++++ b/test/common/test_cli_helper.ml
+@@ -1,6 +1,7 @@
+ open Core
+ 
+ module Time = Core_kernel.Time_ns.Span
++module Unix = Core_unix
+ 
+ let binary_path = "../../../../comby"
+ 
+diff --git a/test/omega/dune b/test/omega/dune
+index 3b31a7e..bf68dcb 100644
+--- a/test/omega/dune
++++ b/test/omega/dune
+@@ -2,20 +2,19 @@
+  (name omega_test_integration)
+  (package comby)
+  (modules
+-;
+-; TODO
+-;
++  ;
++  ; TODO
++  ;
+   test_optional_holes
+   test_special_matcher_cases
+   test_substring_disabled)
+  (inline_tests)
+- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
+- (libraries
+-  comby
+-  cohttp-lwt-unix
+-  core
+-  camlzip))
++ (preprocess
++  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
++ (libraries comby cohttp-lwt-unix core camlzip))
+ 
+ (alias
+-(name runtest)
+-(deps (source_tree example) (source_tree example/src/.ignore-me)))
++ (name runtest)
++ (deps
++  (source_tree example)
++  (source_tree example/src/.ignore-me)))
diff --git a/pkgs/by-name/co/comby/package.nix b/pkgs/by-name/co/comby/package.nix
new file mode 100644
index 000000000000..702e393f1f59
--- /dev/null
+++ b/pkgs/by-name/co/comby/package.nix
@@ -0,0 +1,120 @@
+{
+  ocaml-ng,
+  fetchFromGitHub,
+  lib,
+  zlib,
+  pkg-config,
+  cacert,
+  gmp,
+  libev,
+  autoconf,
+  sqlite,
+  stdenv,
+}:
+let
+  mkCombyPackage =
+    {
+      pname,
+      extraBuildInputs ? [ ],
+      extraNativeInputs ? [ ],
+      preBuild ? "",
+    }:
+    ocamlPackages.buildDunePackage rec {
+      inherit pname preBuild;
+      version = "1.8.1";
+      duneVersion = "3";
+      minimalOCamlVersion = "4.08.1";
+      doCheck = true;
+
+      src = fetchFromGitHub {
+        owner = "comby-tools";
+        repo = "comby";
+        rev = version;
+        sha256 = "sha256-yQrfSzJgJm0OWJxhxst2XjZULIVHeEfPMvMIwH7BYDc=";
+      };
+
+      patches = [ ./comby.patch ];
+
+      nativeBuildInputs = extraNativeInputs;
+
+      buildInputs = [
+        ocamlPackages.core
+        ocamlPackages.core_kernel
+        ocamlPackages.ocaml_pcre
+        ocamlPackages.mparser
+        ocamlPackages.mparser-pcre
+        ocamlPackages.angstrom
+        ocamlPackages.ppx_deriving
+        ocamlPackages.ppx_deriving_yojson
+        ocamlPackages.ppx_sexp_conv
+        ocamlPackages.ppx_sexp_message
+      ]
+      ++ extraBuildInputs;
+
+      nativeCheckInputs = [ cacert ];
+
+      meta = {
+        description = "Tool for searching and changing code structure";
+        mainProgram = "comby";
+        license = lib.licenses.asl20;
+        homepage = "https://comby.dev";
+        broken = true; # Not compatible with ocamlPackages.tar ≥ 3
+      };
+    };
+
+  combyKernel = mkCombyPackage { pname = "comby-kernel"; };
+  combySemantic = mkCombyPackage {
+    pname = "comby-semantic";
+    extraBuildInputs = [ ocamlPackages.cohttp-lwt-unix ];
+  };
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+mkCombyPackage {
+  pname = "comby";
+
+  # tests have to be removed before building otherwise installPhase will fail
+  # cli tests expect a path to the built binary
+  preBuild = ''
+    substituteInPlace test/common/dune \
+      --replace "test_cli_list" "" \
+      --replace "test_cli_helper" "" \
+      --replace "test_cli" ""
+    rm test/common/{test_cli_list,test_cli_helper,test_cli}.ml
+  '';
+
+  extraBuildInputs = [
+    zlib
+    gmp
+    libev
+    sqlite
+    ocamlPackages.shell # This input must appear before `parany` or any other input that propagates `ocamlnet`
+    ocamlPackages.lwt
+    ocamlPackages.patience_diff
+    ocamlPackages.toml
+    ocamlPackages.cohttp-lwt-unix
+    ocamlPackages.textutils
+    ocamlPackages.jst-config
+    ocamlPackages.parany
+    ocamlPackages.conduit-lwt-unix
+    ocamlPackages.lwt_react
+    ocamlPackages.tar-unix
+    ocamlPackages.tls
+    ocamlPackages.ppx_jane
+    ocamlPackages.ppx_expect
+    ocamlPackages.dune-configurator
+    combyKernel
+    combySemantic
+  ]
+  ++ (
+    if !stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64 then
+      [ ocamlPackages.hack_parallel ]
+    else
+      [ ]
+  );
+
+  extraNativeInputs = [
+    autoconf
+    pkg-config
+  ];
+
+}
diff --git a/pkgs/by-name/cu/cubicle/package.nix b/pkgs/by-name/cu/cubicle/package.nix
new file mode 100644
index 000000000000..5abb077e4c9d
--- /dev/null
+++ b/pkgs/by-name/cu/cubicle/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  which,
+  ocaml-ng,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation rec {
+  pname = "cubicle";
+  version = "1.2.0";
+  src = fetchurl {
+    url = "https://github.com/cubicle-model-checker/cubicle/archive/refs/tags/${version}.tar.gz";
+    hash = "sha256-/EtbXpyXqRm0jGcMfGLAEwdr92061edjFys1V7/w6/Y=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    which
+  ]
+  ++ (with ocamlPackages; [
+    findlib
+    ocaml
+  ]);
+
+  buildInputs = with ocamlPackages; [
+    functory
+    num
+  ];
+
+  # https://github.com/cubicle-model-checker/cubicle/issues/1
+  env = {
+    OCAMLC = "ocamlfind ocamlc -package num";
+    OCAMLOPT = "ocamlfind ocamlopt -package num";
+  };
+
+  meta = {
+    description = "Open source model checker for verifying safety properties of array-based systems";
+    mainProgram = "cubicle";
+    homepage = "https://cubicle.lri.fr/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ dwarfmaster ];
+  };
+}
diff --git a/pkgs/by-name/ek/ekrhyper/package.nix b/pkgs/by-name/ek/ekrhyper/package.nix
new file mode 100644
index 000000000000..761f47fcbe77
--- /dev/null
+++ b/pkgs/by-name/ek/ekrhyper/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  perl,
+}:
+let
+  ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
+in
+stdenv.mkDerivation rec {
+  pname = "ekrhyper";
+  version = "1_4_21022014";
+
+  src = fetchurl {
+    url = "http://userpages.uni-koblenz.de/~bpelzer/ekrhyper/ekrh_${version}.tar.gz";
+    sha256 = "sha256-fEe0DIMGj7wO+79/BZf45kykgyTXpbZJsyFSt31XqpM=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    ocaml
+    perl
+  ];
+  setSourceRoot = "export sourceRoot=$(echo */ekrh/src)";
+  preInstall = "export INSTALLDIR=$out";
+  postInstall = ''for i in "$out/casc"/*; do ln -s "$i" "$out/bin/ekrh-casc-$(basename $i)"; done '';
+
+  meta = {
+    description = "Automated first-order theorem prover";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/gl/glsurf/package.nix b/pkgs/by-name/gl/glsurf/package.nix
new file mode 100644
index 000000000000..68b5d6c44a3b
--- /dev/null
+++ b/pkgs/by-name/gl/glsurf/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  makeWrapper,
+  libGLU,
+  libGL,
+  libglut,
+  mpfr,
+  gmp,
+  pkgsHostTarget,
+}:
+
+let
+  inherit (pkgsHostTarget.targetPackages.stdenv) cc;
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14_unsafe_string;
+in
+
+stdenv.mkDerivation rec {
+  pname = "glsurf";
+  version = "3.3.1";
+
+  src = fetchurl {
+    url = "https://raffalli.eu/~christophe/glsurf/glsurf-${version}.tar.gz";
+    sha256 = "0w8xxfnw2snflz8wdr2ca9f5g91w5vbyp1hwlx1v7vg83d4bwqs7";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ (with ocamlPackages; [
+    ocaml
+    findlib
+  ]);
+
+  buildInputs = [
+    libglut
+    libGL
+    libGLU
+    mpfr
+    gmp
+  ]
+  ++ (with ocamlPackages; [
+    camlp4
+    lablgl
+    camlimages
+    num
+  ]);
+
+  postPatch = ''
+    for f in callbacks*/Makefile; do
+      substituteInPlace "$f" --replace-warn "+camlp4" \
+        "${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4"
+    done
+
+    # Fatal error: exception Sys_error("Mutex.unlock: Operation not permitted")
+    sed -i "/gl_started/d" src/draw.ml* src/main.ml
+
+    # Compatibility with camlimages ≥ 5.0.5
+    substituteInPlace src/Makefile --replace-warn camlimages.all_formats camlimages.core
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/doc/glsurf
+    cp ./src/glsurf.opt $out/bin/glsurf
+    cp ./doc/doc.pdf $out/share/doc/glsurf
+    cp -r ./examples $out/share/doc/glsurf
+
+    wrapProgram "$out/bin/glsurf" --set CC "${cc}/bin/${cc.targetPrefix}cc"
+  '';
+
+  meta = {
+    homepage = "https://raffalli.eu/~christophe/glsurf/";
+    description = "Program to draw implicit surfaces and curves";
+    mainProgram = "glsurf";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ja/jackline/package.nix b/pkgs/by-name/ja/jackline/package.nix
new file mode 100644
index 000000000000..3e11b56ab260
--- /dev/null
+++ b/pkgs/by-name/ja/jackline/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+
+ocamlPackages.buildDunePackage {
+  pname = "jackline";
+  version = "unstable-2024-10-21";
+
+  minimalOCamlVersion = "4.13";
+
+  src = fetchFromGitHub {
+    owner = "hannesm";
+    repo = "jackline";
+    rev = "cf6b26e37e37b0b48be9fd2e74fc563375f757f0";
+    hash = "sha256-6QZZ77C1G3x/GOJsUEQMrCatVsyyxNjq36ez/TgeHSY=";
+  };
+
+  postPatch = ''
+    substituteInPlace cli/dune --replace-warn 'notty notty.lwt' 'notty-community.lwt'
+  '';
+
+  nativeBuildInputs = with ocamlPackages; [
+    ppx_sexp_conv
+    ppx_deriving
+  ];
+
+  buildInputs = with ocamlPackages; [
+    erm_xmpp
+    tls
+    tls-lwt
+    mirage-crypto-pk
+    x509
+    domain-name
+    lwt
+    otr
+    astring
+    ptime
+    notty-community
+    sexplib
+    hex
+    uchar
+    uucp
+    uuseg
+    uutf
+    dns-client
+    base64
+    happy-eyeballs-lwt
+    ppx_sexp_conv
+  ];
+
+  meta = {
+    homepage = "https://github.com/hannesm/jackline";
+    description = "Minimalistic secure XMPP client in OCaml";
+    mainProgram = "jackline";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sternenseemann ];
+  };
+}
diff --git a/pkgs/by-name/le/leo2/package.nix b/pkgs/by-name/le/leo2/package.nix
new file mode 100644
index 000000000000..4dfb1b08a3cc
--- /dev/null
+++ b/pkgs/by-name/le/leo2/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  makeWrapper,
+  eprover,
+  ocaml-ng,
+  perl,
+  zlib,
+}:
+let
+  inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
+in
+stdenv.mkDerivation rec {
+  pname = "leo2";
+  version = "1.7.0";
+
+  src = fetchurl {
+    url = "https://page.mi.fu-berlin.de/cbenzmueller/leo/leo2_v${version}.tgz";
+    sha256 = "sha256:1b2q7vsz6s9ighypsigqjm1mzjiq3xgnz5id5ssb4rh9zm190r82";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    eprover
+    ocaml
+    camlp4
+    perl
+  ];
+  buildInputs = [ zlib ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/niklasso/minisat/commit/7eb6015313561a2586032574788fcb133eeaa19f.patch";
+      stripLen = 1;
+      extraPrefix = "lib/";
+      sha256 = "sha256:01ln7hi6nvvkqkhn9hciqizizz5qspvqffgksvgmzn9x7kdd9pnh";
+    })
+  ];
+
+  preConfigure = ''
+    cd src
+    patchShebangs configure
+    substituteInPlace Makefile.pre \
+      --replace '+camlp4' "${camlp4}/lib/ocaml/${ocaml.version}/site-lib/camlp4"
+  '';
+
+  buildFlags = [ "opt" ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-reserved-user-defined-literal";
+
+  preInstall = "mkdir -p $out/bin";
+
+  postInstall = ''
+    mkdir -p "$out/etc"
+    echo -e "e = ${eprover}/bin/eprover\\nepclextract = ${eprover}/bin/epclextract" > "$out/etc/leoatprc"
+
+    wrapProgram $out/bin/leo \
+      --add-flags "--atprc $out/etc/leoatprc"
+  '';
+
+  meta = {
+    description = "High-performance typed higher order prover";
+    mainProgram = "leo";
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd3;
+    homepage = "http://www.leoprover.org/";
+  };
+}
diff --git a/pkgs/by-name/me/megam/ocaml-3.12.patch b/pkgs/by-name/me/megam/ocaml-3.12.patch
new file mode 100644
index 000000000000..8265acf6e4a7
--- /dev/null
+++ b/pkgs/by-name/me/megam/ocaml-3.12.patch
@@ -0,0 +1,12 @@
+diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
+--- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
++++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
+@@ -59,7 +59,7 @@
+ 
+ WITHUNIX =unix.cma -cclib -lunix
+ 
+-WITHSTR =str.cma -cclib -lstr
++WITHSTR =str.cma -cclib -lcamlstr
+ 
+ WITHBIGARRAY =bigarray.cma -cclib -lbigarray
+ 
diff --git a/pkgs/by-name/me/megam/ocaml-includes.patch b/pkgs/by-name/me/megam/ocaml-includes.patch
new file mode 100644
index 000000000000..d4f38949b4d3
--- /dev/null
+++ b/pkgs/by-name/me/megam/ocaml-includes.patch
@@ -0,0 +1,21 @@
+diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
+--- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
++++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
+@@ -41,7 +41,7 @@
+ #
+ # The Caml compilers. #
+ # You may fix here the path to access the Caml compiler on your machine
+-CAMLC = ocamlc -g
++CAMLC = ocamlc -g $(WITHCLIBS)
+ CAMLOPT = ocamlopt -unsafe -ccopt -O4 -ccopt -ffast-math -inline 99999 
+ CAMLDEP = ocamldep
+ CAMLLEX = ocamllex
+@@ -70,7 +70,7 @@
+ WITHDBM =dbm.cma -cclib -lmldbm -cclib -lndbm
+ 
+ #WITHCLIBS =-I /usr/lib/ocaml/3.09.2/caml
+-WITHCLIBS =-I /usr/lib/ocaml/caml
++WITHCLIBS =-I $(CAML_INCLUDES) -I +unix -I +str
+ 
+ ################ End of user's variables #####################
+ 
diff --git a/pkgs/by-name/me/megam/package.nix b/pkgs/by-name/me/megam/package.nix
new file mode 100644
index 000000000000..431488466654
--- /dev/null
+++ b/pkgs/by-name/me/megam/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  ncurses,
+}:
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
+in
+stdenv.mkDerivation {
+  pname = "megam";
+  version = "0.92";
+
+  src = fetchurl {
+    url = "http://hal3.name/megam/megam_src.tgz";
+    sha256 = "dc0e9f59ff8513449fe3bd40b260141f89c88a4edf6ddc8b8a394c758e49724e";
+  };
+
+  patches = [
+    ./ocaml-includes.patch
+    ./ocaml-3.12.patch
+  ];
+
+  postPatch = ''
+    # Deprecated in ocaml 3.10 https://github.com/ocaml/ocaml/commit/f6190f3d0c49c5220d443ee8d03ca5072d68aa87
+    # Deprecated in ocaml 3.08 https://github.com/ocaml/ocaml/commit/0c7aecb88dc696f66f49f3bed54a037361a26b8d
+    substituteInPlace fastdot_c.c --replace copy_double caml_copy_double --replace Bigarray_val Caml_ba_array_val --replace caml_bigarray caml_ba_array
+    # They were already deprecated in 3.12 https://v2.ocaml.org/releases/3.12/htmlman/libref/Array.html
+    substituteInPlace abffs.ml main.ml --replace create_matrix make_matrix
+    substituteInPlace intHashtbl.ml --replace Array.create Array.make
+  '';
+  strictDeps = true;
+
+  nativeBuildInputs = [ ocaml ];
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [
+    "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
+    ("WITHBIGARRAY=" + lib.optionalString (lib.versionOlder ocaml.version "4.08.0") "bigarray.cma")
+    "all"
+    "opt"
+  ];
+
+  # see https://bugzilla.redhat.com/show_bug.cgi?id=435559
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 megam $out/bin/megam
+    install -Dm755 megam.opt $out/bin/megam.opt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MEGA Model Optimization Package";
+    longDescription = ''
+      The software here is an implementation of maximum likelihood and maximum a
+      posterior optimization of the parameters of these models. The algorithms
+      used are much more efficient than the iterative scaling techniques used in
+      almost every other maxent package out there.
+    '';
+    homepage = "http://www.umiacs.umd.edu/~hal/megam";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ leixb ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ml/mldonkey/gettext-0.25.patch b/pkgs/by-name/ml/mldonkey/gettext-0.25.patch
new file mode 100644
index 000000000000..1c4e6381ed54
--- /dev/null
+++ b/pkgs/by-name/ml/mldonkey/gettext-0.25.patch
@@ -0,0 +1,14 @@
+diff --git a/config/configure.in b/config/configure.in
+index f2dd838b..e1b5ed47 100644
+--- a/config/configure.in
++++ b/config/configure.in
+@@ -10,6 +10,9 @@ AC_CONFIG_SRCDIR([Makefile.config.in])
+ AC_CONFIG_HEADER(config.h)
+ AC_CONFIG_MACRO_DIR([m4])
+ 
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ CONFIGURE_RUN=yes
+ CONFIGURE_ARGUMENTS=$ac_configure_args
+ echo "Arguments to configure: $CONFIGURE_ARGUMENTS"
diff --git a/pkgs/by-name/ml/mldonkey/package.nix b/pkgs/by-name/ml/mldonkey/package.nix
new file mode 100644
index 000000000000..172616c140ed
--- /dev/null
+++ b/pkgs/by-name/ml/mldonkey/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  ocaml-ng,
+  pkg-config,
+  zlib,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation rec {
+  pname = "mldonkey";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ygrek";
+    repo = "mldonkey";
+    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
+  };
+
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace config/Makefile.in \
+      --replace-fail '+camlp4' '${ocamlPackages.camlp4}/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/camlp4'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    ocamlPackages.camlp4
+    ocamlPackages.findlib
+    ocamlPackages.ocaml
+    pkg-config
+  ];
+
+  buildInputs = [
+    ocamlPackages.num
+    zlib
+  ];
+
+  preAutoreconf = ''
+    cd config
+  '';
+
+  postAutoreconf = ''
+    cd ..
+  '';
+
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -DPROTOTYPES=1";
+  }
+  # https://github.com/ygrek/mldonkey/issues/117
+  // lib.optionalAttrs stdenv.cc.isClang {
+    CXXFLAGS = "-std=c++98";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-liconv";
+  };
+
+  meta = {
+    description = "Client for many p2p networks, with multiple frontends";
+    homepage = "https://github.com/ygrek/mldonkey";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/or/orpie/package.nix b/pkgs/by-name/or/orpie/package.nix
new file mode 100644
index 000000000000..d24408fb2305
--- /dev/null
+++ b/pkgs/by-name/or/orpie/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "orpie";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "pelzlpj";
+    repo = "orpie";
+    tag = "release-${version}";
+    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
+  };
+
+  patches = [ ./prefix.patch ];
+
+  preConfigure = ''
+    substituteInPlace src/orpie/install.ml.in --replace '@prefix@' $out
+  '';
+
+  nativeBuildInputs = [ ocamlPackages.camlp5 ];
+  buildInputs = with ocamlPackages; [
+    curses
+    num
+    gsl
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Curses-based RPN calculator";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ obadz ];
+  };
+}
diff --git a/pkgs/by-name/or/orpie/prefix.patch b/pkgs/by-name/or/orpie/prefix.patch
new file mode 100644
index 000000000000..41e72ca6d616
--- /dev/null
+++ b/pkgs/by-name/or/orpie/prefix.patch
@@ -0,0 +1,11 @@
+--- a/src/orpie/dune	2021-10-05 06:09:09.040120000 +0200
++++ b/src/orpie/dune	2021-10-05 06:10:06.568418512 +0200
+@@ -18,7 +18,7 @@
+ ; Support $PREFIX for overriding installation location
+ (rule
+   (targets install.ml)
+-  (action (run %{project_root}/scripts/compute_prefix subst %{deps} %{targets}))
++  (action (copy# %{deps} %{targets}))
+   (deps (file install.ml.in)))
+ 
+ 
diff --git a/pkgs/by-name/pr/prooftree/package.nix b/pkgs/by-name/pr/prooftree/package.nix
new file mode 100644
index 000000000000..9a63282d858e
--- /dev/null
+++ b/pkgs/by-name/pr/prooftree/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  ncurses,
+  ocaml-ng,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_12;
+in
+stdenv.mkDerivation rec {
+  pname = "prooftree";
+  version = "0.14";
+
+  src = fetchurl {
+    url = "https://askra.de/software/prooftree/releases/prooftree-${version}.tar.gz";
+    sha256 = "sha256-nekV2UnjibOk4h0jZ1jV7W5pE/hXWb3fUoLTJb3Jzc0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ (with ocamlPackages; [
+    ocaml
+    findlib
+    camlp5
+  ]);
+  buildInputs = [ ncurses ] ++ (with ocamlPackages; [ lablgtk ]);
+
+  prefixKey = "--prefix ";
+
+  meta = {
+    description = "Program for proof-tree visualization";
+    mainProgram = "prooftree";
+    longDescription = ''
+      Prooftree is a program for proof-tree visualization during interactive
+      proof development in a theorem prover. It is currently being developed
+      for Coq and Proof General. Prooftree helps against getting lost between
+      different subgoals in interactive proof development. It clearly shows
+      where the current subgoal comes from and thus helps in developing the
+      right plan for solving it.
+
+      Prooftree uses different colors for the already proven subgoals, the
+      current branch in the proof and the still open subgoals. Sequent texts
+      are not displayed in the proof tree itself, but they are shown as a
+      tool-tip when the mouse rests over a sequent symbol. Long proof commands
+      are abbreviated in the tree display, but show up in full length as
+      tool-tip. Both, sequents and proof commands, can be shown in the display
+      below the tree (on single click) or in a separate window (on double or
+      shift-click).
+    '';
+    homepage = "http://askra.de/software/prooftree";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.jwiegley ];
+    license = lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/by-name/rm/rml/package.nix b/pkgs/by-name/rm/rml/package.nix
new file mode 100644
index 000000000000..9215ce099eb8
--- /dev/null
+++ b/pkgs/by-name/rm/rml/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ocaml-ng,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation rec {
+  pname = "rml";
+  version = "1.09.07";
+
+  src = fetchFromGitHub {
+    owner = "reactiveml";
+    repo = "rml";
+    rev = "rml-${version}-2021-07-26";
+    hash = "sha256-UFqXQBeIQMSV4O439j9s06p1hh7xA98Tu79FsjK9PIY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = with ocamlPackages; [
+    ocaml
+  ];
+
+  buildInputs = with ocamlPackages; [
+    num
+  ];
+
+  prefixKey = "-prefix ";
+
+  meta = {
+    description = "ReactiveML: a programming language for implementing interactive systems";
+    homepage = "https://rml.lri.fr";
+    license = with lib.licenses; [
+      qpl
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/by-name/sa/sail-riscv/package.nix b/pkgs/by-name/sa/sail-riscv/package.nix
new file mode 100644
index 000000000000..126dc68a3dfe
--- /dev/null
+++ b/pkgs/by-name/sa/sail-riscv/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  cmake,
+  gmp,
+  pkg-config,
+  ocamlPackages,
+  ninja,
+  z3,
+}:
+let
+  inherit (ocamlPackages) sail;
+in
+stdenv.mkDerivation rec {
+  pname = "sail-riscv";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "riscv";
+    repo = "sail-riscv";
+    rev = version;
+    hash = "sha256-50ATe3DQcdyNOqP85mEMyEwxzpBOplzRN9ulaJNo9zo=";
+  };
+
+  nativeBuildInputs = [
+    z3
+    cmake
+    pkg-config
+    ninja
+    sail
+  ];
+  buildInputs = [
+    gmp
+  ];
+  strictDeps = true;
+
+  # sail-riscv 0.8 fails to install without compressed_changelog
+  ninjaFlags = [ "compressed_changelog" ];
+
+  meta = {
+    homepage = "https://github.com/riscv/sail-riscv";
+    description = "Formal specification of the RISC-V architecture, written in Sail";
+    maintainers = [ ];
+    license = lib.licenses.bsd2;
+  };
+}
diff --git a/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch b/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
new file mode 100644
index 000000000000..1933fc25c4da
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
@@ -0,0 +1,21 @@
+diff --git i/minisat/core/SolverTypes.h w/minisat/core/SolverTypes.h
+--- i/minisat/core/SolverTypes.h
++++ w/minisat/core/SolverTypes.h
+@@ -47,7 +47,7 @@ struct Lit {
+     int     x;
+ 
+     // Use this as a constructor:
+-    friend Lit mkLit(Var var, bool sign = false);
++    friend Lit mkLit(Var var, bool sign);
+ 
+     bool operator == (Lit p) const { return x == p.x; }
+     bool operator != (Lit p) const { return x != p.x; }
+@@ -55,7 +55,7 @@ struct Lit {
+ };
+ 
+ 
+-inline  Lit  mkLit     (Var var, bool sign) { Lit p; p.x = var + var + (int)sign; return p; }
++inline  Lit  mkLit     (Var var, bool sign = false) { Lit p; p.x = var + var + (int)sign; return p; }
+ inline  Lit  operator ~(Lit p)              { Lit q; q.x = p.x ^ 1; return q; }
+ inline  Lit  operator ^(Lit p, bool b)      { Lit q; q.x = p.x ^ (unsigned int)b; return q; }
+ inline  bool sign      (Lit p)              { return p.x & 1; }
diff --git a/pkgs/by-name/sa/satallax/minisat-fenv.patch b/pkgs/by-name/sa/satallax/minisat-fenv.patch
new file mode 100644
index 000000000000..31e481bd6696
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/minisat-fenv.patch
@@ -0,0 +1,57 @@
+diff --git a/core/Main.cc b/core/Main.cc
+index 2b0d97b..9ba985d 100644
+--- a/core/Main.cc
++++ b/core/Main.cc
+@@ -77,9 +77,13 @@ int main(int argc, char** argv)
+         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
+         // printf("This is MiniSat 2.0 beta\n");
+         
+-#if defined(__linux__)
+-        fpu_control_t oldcw, newcw;
+-        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
++#if defined(__linux__) && defined(__x86_64__)
++        fenv_t fenv;
++
++        fegetenv(&fenv);
++        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
++        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
++        fesetenv(&fenv);
+         printf("WARNING: for repeatability, setting FPU to use double precision\n");
+ #endif
+         // Extra options:
+diff --git a/simp/Main.cc b/simp/Main.cc
+index 2804d7f..7fbdb33 100644
+--- a/simp/Main.cc
++++ b/simp/Main.cc
+@@ -78,9 +78,13 @@ int main(int argc, char** argv)
+         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
+         // printf("This is MiniSat 2.0 beta\n");
+         
+-#if defined(__linux__)
+-        fpu_control_t oldcw, newcw;
+-        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
++#if defined(__linux__) && defined(__x86_64__)
++        fenv_t fenv;
++
++        fegetenv(&fenv);
++        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
++        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
++        fesetenv(&fenv);
+         printf("WARNING: for repeatability, setting FPU to use double precision\n");
+ #endif
+         // Extra options:
+diff --git a/utils/System.h b/utils/System.h
+index 1758192..840bee5 100644
+--- a/utils/System.h
++++ b/utils/System.h
+@@ -21,8 +21,8 @@ OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWA
+ #ifndef Minisat_System_h
+ #define Minisat_System_h
+ 
+-#if defined(__linux__)
+-#include <fpu_control.h>
++#if defined(__linux__) && defined(__x86_64__)
++#include <fenv.h>
+ #endif
+ 
+ #include "mtl/IntTypes.h"
diff --git a/pkgs/by-name/sa/satallax/package.nix b/pkgs/by-name/sa/satallax/package.nix
new file mode 100644
index 000000000000..dba033ed0989
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  zlib,
+  which,
+  eprover,
+  makeWrapper,
+  coq,
+}:
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
+in
+stdenv.mkDerivation rec {
+  pname = "satallax";
+  version = "2.7";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    ocaml
+    which
+    eprover
+    coq
+  ];
+  buildInputs = [ zlib ];
+
+  src = fetchurl {
+    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/${pname}-${version}.tar.gz";
+    sha256 = "1kvxn8mc35igk4vigi5cp7w3wpxk2z3bgwllfm4n3h2jfs0vkpib";
+  };
+
+  patches = [
+    # GCC9 doesn't allow default value in friend declaration.
+    ./fix-declaration-gcc9.patch
+  ];
+
+  prePatch = ''
+    patch -p1 -i ${./minisat-fenv.patch} -d minisat
+  '';
+
+  preConfigure = ''
+    mkdir fake-tools
+    echo "echo 'Nix-build-host.localdomain'" > fake-tools/hostname
+    chmod a+x fake-tools/hostname
+    export PATH="$PATH:$PWD/fake-tools"
+
+    (
+      cd picosat-*
+      ./configure
+      make
+    )
+    export PATH="$PATH:$PWD/libexec/satallax"
+
+    mkdir -p "$out/libexec/satallax"
+    cp picosat-*/picosat picosat-*/picomus "$out/libexec/satallax"
+
+    (
+      cd minisat
+      export MROOT=$PWD
+      cd core
+      make
+      cd ../simp
+      make
+    )
+  '';
+
+  # error: invalid suffix on literal; C++11 requires a space between literal and identifier
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-reserved-user-defined-literal";
+
+  installPhase = ''
+    mkdir -p "$out/share/doc/satallax" "$out/bin" "$out/lib" "$out/lib/satallax"
+    cp bin/satallax.opt "$out/bin/satallax"
+    wrapProgram "$out/bin/satallax" \
+      --suffix PATH : "${
+        lib.makeBinPath [
+          coq
+          eprover
+        ]
+      }:$out/libexec/satallax" \
+      --add-flags "-M" --add-flags "$out/lib/satallax/modes"
+
+    cp LICENSE README "$out/share/doc/satallax"
+
+    cp bin/*.so "$out/lib"
+
+    cp -r modes "$out/lib/satallax/"
+    cp -r problems "$out/lib/satallax/"
+    cp -r coq* "$out/lib/satallax/"
+  '';
+
+  doCheck = stdenv.hostPlatform.isLinux;
+
+  checkPhase = ''
+    runHook preCheck
+    if bash ./test | grep ERROR; then
+      echo "Tests failed"
+      exit 1
+    fi
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Automated theorem prover for higher-order logic";
+    mainProgram = "satallax";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    downloadPage = "http://www.ps.uni-saarland.de/~cebrown/satallax/downloads.php";
+    homepage = "http://www.ps.uni-saarland.de/~cebrown/satallax/index.php";
+  };
+}
diff --git a/pkgs/by-name/st/statverif/package.nix b/pkgs/by-name/st/statverif/package.nix
new file mode 100644
index 000000000000..8a58980cd15f
--- /dev/null
+++ b/pkgs/by-name/st/statverif/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+}:
+let
+  ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
+in
+stdenv.mkDerivation rec {
+  pname = "statverif";
+  version = "1.86pl4";
+
+  src = fetchurl {
+    url = "http://prosecco.gforge.inria.fr/personal/bblanche/proverif/proverif${version}.tar.gz";
+    sha256 = "163vdcixs764jj8xa08w80qm4kcijf7xj911yp8jvz6pi1q5g13i";
+  };
+
+  pf-patch = fetchurl {
+    url = "http://markryan.eu/research/statverif/files/proverif-${version}-statverif-2657ab4.patch";
+    sha256 = "113jjhi1qkcggbsmbw8fa9ln8vs7vy2r288szks7rn0jjn0wxmbw";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ ocaml ];
+
+  patchPhase = "patch -p1 < ${pf-patch}";
+  buildPhase = "./build";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./proverif      $out/bin/statverif
+    cp ./proveriftotex $out/bin/statveriftotex
+  '';
+
+  meta = {
+    description = "Verification of stateful processes (via Proverif)";
+    homepage = "https://markryan.eu/research/statverif/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+  };
+}
diff --git a/pkgs/by-name/te/teyjus/package.nix b/pkgs/by-name/te/teyjus/package.nix
new file mode 100644
index 000000000000..6e30fce219c9
--- /dev/null
+++ b/pkgs/by-name/te/teyjus/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+  gcc14Stdenv,
+  flex,
+  bison,
+}:
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
+  stdenv = gcc14Stdenv;
+in
+(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
+  pname = "teyjus";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "teyjus";
+    repo = "teyjus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    flex
+    bison
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Efficient implementation of the Lambda Prolog language";
+    homepage = "https://github.com/teyjus/teyjus";
+    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.bcdarwin ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/vi/virt-top/gettext-0.25.patch b/pkgs/by-name/vi/virt-top/gettext-0.25.patch
new file mode 100644
index 000000000000..476dbf7d722c
--- /dev/null
+++ b/pkgs/by-name/vi/virt-top/gettext-0.25.patch
@@ -0,0 +1,10 @@
+--- a/configure.ac.orig	2025-08-23 01:41:53
++++ b/configure.ac	2025-08-23 01:42:14
+@@ -123,6 +123,7 @@
+ 
+ dnl Check for gettext.
+ AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.25])
+ 
+ dnl Write gettext modules for the programs.
+ dnl http://www.le-gall.net/sylvain+violaine/documentation/ocaml-gettext/html/reference-manual/ch03s04.html
diff --git a/pkgs/by-name/vi/virt-top/package.nix b/pkgs/by-name/vi/virt-top/package.nix
new file mode 100644
index 000000000000..4846c25e4146
--- /dev/null
+++ b/pkgs/by-name/vi/virt-top/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  ocaml-ng,
+  autoreconfHook,
+  libxml2,
+  pkg-config,
+  getopt,
+  gettext,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation rec {
+  pname = "virt-top";
+  version = "1.1.2";
+
+  src = fetchgit {
+    url = "git://git.annexia.org/virt-top.git";
+    rev = "v${version}";
+    hash = "sha256-C1a47pWtjb38bnwmZ2Zq7/LlW3+BF5BGNMRFi97/ngU=";
+  };
+
+  patches = [
+    ./gettext-0.25.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    getopt
+    ocamlPackages.ocaml
+    ocamlPackages.findlib
+  ];
+  buildInputs =
+    with ocamlPackages;
+    [
+      calendar
+      curses
+      gettext-stub
+      ocaml_libvirt
+    ]
+    ++ [ libxml2 ];
+
+  postPatch = ''
+    substituteInPlace ocaml-dep.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
+  '';
+
+  meta = {
+    description = "Top-like utility for showing stats of virtualized domains";
+    homepage = "https://people.redhat.com/~rjones/virt-top/";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "virt-top";
+  };
+}
diff --git a/pkgs/by-name/wy/wyrd/package.nix b/pkgs/by-name/wy/wyrd/package.nix
new file mode 100644
index 000000000000..41ab7452bfe6
--- /dev/null
+++ b/pkgs/by-name/wy/wyrd/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  ocaml-ng,
+  remind,
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wyrd";
+  version = "1.7.4";
+
+  src = fetchFromGitLab {
+    owner = "wyrd-calendar";
+    repo = "wyrd";
+    tag = finalAttrs.version;
+    hash = "sha256-9HCwc4yrBi0D+fv7vOPstxN1tqqNyGRgpkce1uLVxTg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    ocamlPackages.findlib
+    ocamlPackages.ocaml
+    ocamlPackages.odoc
+  ];
+
+  buildInputs = [
+    ocamlPackages.camlp-streams
+    ocamlPackages.curses
+    ocamlPackages.yojson
+    remind
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/wyrd" \
+      --prefix PATH : "${lib.makeBinPath [ remind ]}"
+  '';
+
+  meta = {
+    description = "Text-based front-end to Remind";
+    longDescription = ''
+      Wyrd is a text-based front-end to Remind, a sophisticated
+      calendar and alarm program. Remind's power lies in its
+      programmability, and Wyrd does not hide this capability behind
+      flashy GUI dialogs. Rather, Wyrd is designed to make you more
+      efficient at editing your reminder files directly.
+    '';
+    homepage = "https://gitlab.com/wyrd-calendar/wyrd";
+    downloadPage = "https://gitlab.com/wyrd-calendar/wyrd";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.prikhi ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wyrd";
+  };
+})
diff --git a/pkgs/development/compilers/rml/default.nix b/pkgs/development/compilers/rml/default.nix
deleted file mode 100644
index a240286ff31d..000000000000
--- a/pkgs/development/compilers/rml/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rml";
-  version = "1.09.07";
-
-  src = fetchFromGitHub {
-    owner = "reactiveml";
-    repo = "rml";
-    rev = "rml-${version}-2021-07-26";
-    hash = "sha256-UFqXQBeIQMSV4O439j9s06p1hh7xA98Tu79FsjK9PIY=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = with ocamlPackages; [
-    ocaml
-  ];
-
-  buildInputs = with ocamlPackages; [
-    num
-  ];
-
-  prefixKey = "-prefix ";
-
-  meta = {
-    description = "ReactiveML: a programming language for implementing interactive systems";
-    homepage = "https://rml.lri.fr";
-    license = with lib.licenses; [
-      qpl
-      lgpl21Plus
-    ];
-    maintainers = with lib.maintainers; [ wegank ];
-  };
-}
diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
deleted file mode 100644
index 813a4d751bfc..000000000000
--- a/pkgs/development/compilers/teyjus/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildDunePackage,
-  stdenv,
-  flex,
-  bison,
-}:
-
-(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
-  pname = "teyjus";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "teyjus";
-    repo = "teyjus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-N4XKDd0NFr501PYUdb7PM2sWh0uD1/SUFXoMr10f064=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    flex
-    bison
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Efficient implementation of the Lambda Prolog language";
-    homepage = "https://github.com/teyjus/teyjus";
-    changelog = "https://github.com/teyjus/teyjus/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.bcdarwin ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/tools/comby/comby.patch b/pkgs/development/tools/comby/comby.patch
deleted file mode 100644
index b780560093d4..000000000000
--- a/pkgs/development/tools/comby/comby.patch
+++ /dev/null
@@ -1,1076 +0,0 @@
-diff --git a/comby-kernel.opam b/comby-kernel.opam
-index 9db7cc5..83e6e7b 100644
---- a/comby-kernel.opam
-+++ b/comby-kernel.opam
-@@ -20,7 +20,7 @@ build: [
- depends: [
-   "dune" {>= "2.8.0"}
-   "ocaml" {>= "4.08.1"}
--  "core_kernel"
-+  "core-kernel" {>= "v0.16.0"}
-   "mparser" {>= "1.3"}
-   "mparser-pcre"
-   "ppx_deriving"
-diff --git a/comby-semantic.opam b/comby-semantic.opam
-index 88563f6..fbbc122 100644
---- a/comby-semantic.opam
-+++ b/comby-semantic.opam
-@@ -20,7 +20,7 @@ build: [
- depends: [
-   "dune" {>= "2.8.0"}
-   "ocaml" {>= "4.08.1"}
--  "core_kernel"
-+  "core_kernel" {>= "v0.15.0"}
-   "ppx_deriving"
-   "lwt"
-   "cohttp"
-diff --git a/comby.opam b/comby.opam
-index 9e5d96b..d5be316 100644
---- a/comby.opam
-+++ b/comby.opam
-@@ -31,7 +31,7 @@ depends: [
-   "cohttp-lwt-unix"
-   "comby-kernel" {= "1.7.0"}
-   "comby-semantic" {= "1.7.0"}
--  "core"
-+  "core" {>= "v0.16.0"}
-   "hack_parallel" {arch != "arm32" & arch != "arm64"}
-   "lwt"
-   "lwt_react"
-diff --git a/lib/app/configuration/command_configuration.ml b/lib/app/configuration/command_configuration.ml
-index 75c3107..29826a9 100644
---- a/lib/app/configuration/command_configuration.ml
-+++ b/lib/app/configuration/command_configuration.ml
-@@ -1,7 +1,7 @@
- open Core
- open Camlzip
- 
--open Polymorphic_compare
-+open Poly
- 
- open Comby_kernel
- 
-@@ -16,21 +16,21 @@ type 'a next =
- 
- let fold_directory ?(sorted=false) root ~init ~f =
-   let rec aux acc absolute_path depth =
--    if Sys.is_file absolute_path = `Yes then
-+    if Sys_unix.is_file absolute_path = `Yes then
-       match f acc ~depth ~absolute_path ~is_file:true with
-       | Continue acc
-       | Skip acc -> acc
--    else if Sys.is_directory absolute_path = `Yes then
-+    else if Sys_unix.is_directory absolute_path = `Yes then
-       match f acc ~depth ~absolute_path ~is_file:false with
-       | Skip acc -> acc
-       | Continue acc ->
-         let dir_contents =
-           if Option.is_some (Sys.getenv "COMBY_TEST") || sorted then
--            Sys.ls_dir absolute_path
-+            Sys_unix.ls_dir absolute_path
-             |> List.sort ~compare:String.compare
-             |> List.rev
-           else
--            Sys.ls_dir absolute_path
-+            Sys_unix.ls_dir absolute_path
-         in
-         List.fold dir_contents ~init:acc ~f:(fun acc subdir ->
-             aux acc (Filename.concat absolute_path subdir) (depth + 1))
-@@ -50,8 +50,8 @@ let parse_source_directories
-   let exact_file_paths, file_patterns =
-     List.partition_map file_filters ~f:(fun path ->
-         let is_exact path =
--          (String.contains path '/' && Sys.is_file path = `Yes)
--          || (Sys.is_file ("." ^/ path) = `Yes) (* See if it matches something in the current directory *)
-+          (String.contains path '/' && Sys_unix.is_file path = `Yes)
-+          || (Sys_unix.is_file ("." ^/ path) = `Yes) (* See if it matches something in the current directory *)
-         in
-         if is_exact path then Either.First path else Either.Second path)
-   in
-@@ -167,8 +167,8 @@ let parse_templates ?metasyntax ?(warn_for_missing_file_in_dir = false) paths =
-   let f acc ~depth:_ ~absolute_path ~is_file =
-     let is_leaf_directory absolute_path =
-       not is_file &&
--      Sys.ls_dir absolute_path
--      |> List.for_all ~f:(fun path -> Sys.is_directory (absolute_path ^/ path) = `No)
-+      Sys_unix.ls_dir absolute_path
-+      |> List.for_all ~f:(fun path -> Sys_unix.is_directory (absolute_path ^/ path) = `No)
-     in
-     if is_leaf_directory absolute_path then
-       match parse_directory absolute_path with
-@@ -178,7 +178,7 @@ let parse_templates ?metasyntax ?(warn_for_missing_file_in_dir = false) paths =
-       Continue acc
-   in
-   List.concat_map paths ~f:(fun path ->
--      if Sys.is_directory path = `Yes then
-+      if Sys_unix.is_directory path = `Yes then
-         fold_directory path ~sorted:true ~init:[] ~f
-       else
-         parse_toml ?metasyntax path)
-@@ -428,7 +428,7 @@ let parse_metasyntax metasyntax_path =
-   match metasyntax_path with
-   | None -> Matchers.Metasyntax.default_metasyntax
-   | Some metasyntax_path ->
--    match Sys.file_exists metasyntax_path with
-+    match Sys_unix.file_exists metasyntax_path with
-     | `No | `Unknown ->
-       Format.eprintf "Could not open file: %s@." metasyntax_path;
-       exit 1
-@@ -477,14 +477,14 @@ let emit_errors { input_options; output_options; _ } =
-     ; Option.is_some input_options.directory_depth
-       && Option.value_exn (input_options.directory_depth) < 0
-     , "-depth must be 0 or greater."
--    ; Sys.is_directory input_options.target_directory = `No
-+    ; Sys_unix.is_directory input_options.target_directory = `No
-     , "Directory specified with -d or -directory is not a directory."
-     ; output_options.json_only_diff && not output_options.json_lines
-     , "-json-only-diff can only be supplied with -json-lines."
-     ; (Option.is_some output_options.chunk_matches) && Option.is_some input_options.zip_file
-     , "chunk-matches output format is not supported for zip files."
-     ; Option.is_some output_options.interactive_review &&
--      (not (String.equal input_options.target_directory (Sys.getcwd ())))
-+      (not (String.equal input_options.target_directory (Sys_unix.getcwd ())))
-     , "Please remove the -d option and `cd` to the directory where you want to \
-        review from. The -review, -editor, or -default-no options should only be run \
-        at the root directory of the project files to patch."
-@@ -492,11 +492,11 @@ let emit_errors { input_options; output_options; _ } =
-          match input_options.templates with
-          | Some inputs ->
-            List.find_map inputs ~f:(fun input ->
--               if Sys.is_file input = `Yes then
-+               if Sys_unix.is_file input = `Yes then
-                  (match Toml.Parser.from_filename input with
-                   | `Error (s, _) -> Some s
-                   | _ -> None)
--               else if not (Sys.is_directory input = `Yes) then
-+               else if not (Sys_unix.is_directory input = `Yes) then
-                  Some (Format.sprintf "Directory %S specified with -templates is not a directory." input)
-                else
-                  None)
-@@ -611,7 +611,7 @@ let filter_zip_entries file_filters exclude_directory_prefix exclude_file_prefix
- 
- let syntax custom_matcher_path =
-   match
--    Sys.file_exists custom_matcher_path with
-+    Sys_unix.file_exists custom_matcher_path with
-   | `No | `Unknown ->
-     Format.eprintf "Could not open file: %s@." custom_matcher_path;
-     exit 1
-@@ -795,7 +795,7 @@ let create
-     | Directory ->
-       let target_directory =
-         if target_directory = "." then
--          Filename.realpath target_directory
-+          Filename_unix.realpath target_directory
-         else
-           target_directory
-       in
-diff --git a/lib/app/configuration/dune b/lib/app/configuration/dune
-index e0f9748..e417cfe 100644
---- a/lib/app/configuration/dune
-+++ b/lib/app/configuration/dune
-@@ -1,6 +1,21 @@
- (library
--  (name configuration)
--  (public_name comby.configuration)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_deriving.show ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
--  (libraries comby-kernel comby-semantic comby.patdiff comby.camlzip core yojson ppx_deriving_yojson toml lwt lwt.unix tar tar-unix))
-+ (name configuration)
-+ (public_name comby.configuration)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving.show ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
-+ (libraries
-+  comby-kernel
-+  comby-semantic
-+  comby.patdiff
-+  comby.camlzip
-+  core
-+  core_unix.sys_unix
-+  yojson
-+  ppx_deriving_yojson
-+  toml
-+  lwt
-+  lwt.unix
-+  tar
-+  tar-unix))
-diff --git a/lib/app/configuration/external_semantic.ml b/lib/app/configuration/external_semantic.ml
-index bdc7051..ac69b1b 100644
---- a/lib/app/configuration/external_semantic.ml
-+++ b/lib/app/configuration/external_semantic.ml
-@@ -2,13 +2,10 @@ open Core_kernel
- 
- open Comby_semantic
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- let lsif_hover ~name:_ ~filepath ~line ~column =
--  String.chop_prefix_if_exists filepath ~prefix:(Sys.getcwd ()) |> fun filepath_relative_root ->
-+  String.chop_prefix_if_exists filepath ~prefix:(Sys_unix.getcwd ()) |> fun filepath_relative_root ->
-   if debug then Format.printf "File relative root: %s@." filepath;
-   if debug then Format.printf "Querying type at %d::%d@." line column;
-   let context =
-diff --git a/lib/app/dune b/lib/app/dune
-index 2ed553c..a91f826 100644
---- a/lib/app/dune
-+++ b/lib/app/dune
-@@ -1,9 +1,8 @@
- (library
--  (name comby)
--  (public_name comby)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
--  (libraries 
--   core 
--   comby-kernel
--   comby.pipeline))
-+ (name comby)
-+ (public_name comby)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
-+ (libraries core comby-kernel comby.pipeline))
-diff --git a/lib/app/interactive/dune b/lib/app/interactive/dune
-index 815aff5..63c1757 100644
---- a/lib/app/interactive/dune
-+++ b/lib/app/interactive/dune
-@@ -1,5 +1,12 @@
- (library
--  (name interactive)
--  (public_name comby.interactive)
--  (preprocess (pps ppx_sexp_conv))
--  (libraries comby-kernel comby.configuration core shell.filename_extended lwt lwt.unix))
-+ (name interactive)
-+ (public_name comby.interactive)
-+ (preprocess
-+  (pps ppx_sexp_conv))
-+ (libraries
-+  comby-kernel
-+  comby.configuration
-+  core
-+  shell.filename_extended
-+  lwt
-+  lwt.unix))
-diff --git a/lib/app/interactive/interactive.ml b/lib/app/interactive/interactive.ml
-index d4bf200..b27105a 100644
---- a/lib/app/interactive/interactive.ml
-+++ b/lib/app/interactive/interactive.ml
-@@ -1,5 +1,6 @@
- open Core
- open Lwt
-+module Unix = Core_unix
- 
- open Configuration
- 
-@@ -37,6 +38,7 @@ module Diff = struct
-           ~big_enough:line_big_enough
-           ~prev
-           ~next
-+          ()
-       | Some prog ->
-         let compare x y =
-           let cmd = sprintf "%s %S %S" prog x y in
-@@ -52,7 +54,7 @@ module Diff = struct
-             let compare = compare
-           end)
-         in
--        P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next
-+        P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next ()
-     in
-     match float_tolerance with
-     | None -> hunks
-diff --git a/lib/app/pipeline/dune b/lib/app/pipeline/dune
-index 3369b9e..e6ec880 100644
---- a/lib/app/pipeline/dune
-+++ b/lib/app/pipeline/dune
-@@ -1,11 +1,23 @@
- (library
--  (name pipeline)
--  (public_name comby.pipeline)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_sexp_conv ppx_deriving_yojson))
--  (libraries comby-kernel comby.statistics comby.configuration comby.interactive comby.camlzip core core.uuid yojson ppx_deriving_yojson parany
--    (select parallel_hack.ml from
--      (hack_parallel -> parallel_hack.available.ml)
--      (!hack_parallel -> parallel_hack.parany_fallback.ml)) 
--  ))
--
-+ (name pipeline)
-+ (public_name comby.pipeline)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_sexp_conv ppx_deriving_yojson))
-+ (libraries
-+  comby-kernel
-+  comby.statistics
-+  comby.configuration
-+  comby.interactive
-+  comby.camlzip
-+  core
-+  core_unix.uuid
-+  yojson
-+  ppx_deriving_yojson
-+  parany
-+  (select
-+   parallel_hack.ml
-+   from
-+   (hack_parallel -> parallel_hack.available.ml)
-+   (!hack_parallel -> parallel_hack.parany_fallback.ml))))
-diff --git a/lib/app/pipeline/parallel_hack.available.ml b/lib/app/pipeline/parallel_hack.available.ml
-index a901eea..ad33070 100644
---- a/lib/app/pipeline/parallel_hack.available.ml
-+++ b/lib/app/pipeline/parallel_hack.available.ml
-@@ -1,4 +1,5 @@
- open Core
-+module Unix = Core_unix
- 
- open Hack_parallel
- 
-diff --git a/lib/app/statistics/dune b/lib/app/statistics/dune
-index b14d5b1..12aff7f 100644
---- a/lib/app/statistics/dune
-+++ b/lib/app/statistics/dune
-@@ -1,6 +1,8 @@
- (library
--  (name statistics)
--  (public_name comby.statistics)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_deriving_yojson))
--  (libraries yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
-+ (name statistics)
-+ (public_name comby.statistics)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving_yojson))
-+ (libraries yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
-diff --git a/lib/app/vendored/patdiff/kernel/src/dune b/lib/app/vendored/patdiff/kernel/src/dune
-index 7a6353d..b79cba2 100644
---- a/lib/app/vendored/patdiff/kernel/src/dune
-+++ b/lib/app/vendored/patdiff/kernel/src/dune
-@@ -1,3 +1,6 @@
--(library (name patdiff_kernel) (public_name comby.patdiff_kernel)
-+(library
-+ (name patdiff_kernel)
-+ (public_name comby.patdiff_kernel)
-  (libraries core_kernel.composition_infix core_kernel patience_diff re)
-- (preprocess (pps ppx_jane)))
-+ (preprocess
-+  (pps ppx_jane)))
-diff --git a/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml b/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
-index 4e064fb..dca77b2 100644
---- a/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
-+++ b/lib/app/vendored/patdiff/kernel/src/float_tolerance.ml
-@@ -287,7 +287,7 @@ end = struct
-           ~running_step:(fun (car, pos) cadr ->
-             match car, cadr with
-             | Same car_lines, Same cadr_lines ->
--              Skip (Same (Array.concat [ car_lines; cadr_lines ]), pos)
-+              Skip {state = (Same (Array.concat [ car_lines; cadr_lines ]), pos)}
-             | Unified _, _ | _, Unified _ ->
-               raise_s
-                 [%message
-@@ -296,7 +296,7 @@ end = struct
-                     (cadr : string Range.t)]
-             | (Prev _ | Next _ | Replace _), (Prev _ | Next _ | Replace _)
-             | Same _, (Prev _ | Next _ | Replace _)
--            | (Prev _ | Next _ | Replace _), Same _ -> Yield ((car, pos), (cadr, Middle)))
-+            | (Prev _ | Next _ | Replace _), Same _ -> Yield {value = (car, pos); state = (cadr, Middle)})
-           ~inner_finished:(fun (last, pos) ->
-             match last, pos with
-             | Unified _, _ ->
-@@ -308,7 +308,7 @@ end = struct
-               Some (last, End))
-           ~finishing_step:(function
-             | None -> Done
--            | Some result -> Yield (result, None))
-+            | Some result -> Yield {value = result; state = None})
-     ;;
- 
-     include struct
-@@ -448,7 +448,7 @@ end = struct
-         ~init:{ prev_start; next_start; ranges = [] }
-         ~running_step:(fun t drop_or_keep ->
-           match (drop_or_keep : Drop_or_keep.t) with
--          | Keep range -> Skip { t with ranges = range :: t.ranges }
-+          | Keep range -> Skip {state = { t with ranges = range :: t.ranges }}
-           | Drop n ->
-             let hunk = to_hunk t in
-             let t =
-@@ -457,11 +457,11 @@ end = struct
-               ; ranges = []
-               }
-             in
--            if List.is_empty (Hunk.ranges hunk) then Skip t else Yield (hunk, t))
-+            if List.is_empty (Hunk.ranges hunk) then Skip {state = t} else Yield {value = hunk; state = t})
-         ~inner_finished:(fun t -> if List.is_empty t.ranges then None else Some t)
-         ~finishing_step:(function
-           | None -> Done
--          | Some t -> Yield (to_hunk t, None))
-+          | Some t -> Yield {value = to_hunk t; state = None})
-     ;;
-   end
- 
-diff --git a/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml b/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
-index 4f53a0b..88ee0e3 100644
---- a/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
-+++ b/lib/app/vendored/patdiff/kernel/src/patdiff_core.ml
-@@ -138,6 +138,7 @@ module Make (Output_impls : Output_impls) = struct
-       ~big_enough:line_big_enough
-       ~prev
-       ~next
-+      ()
-   ;;
- 
-   type word_or_newline =
-@@ -345,6 +346,7 @@ module Make (Output_impls : Output_impls) = struct
-       ~big_enough:word_big_enough
-       ~prev:prev_pieces
-       ~next:next_pieces
-+      ()
-   ;;
- 
-   let ranges_are_just_whitespace (ranges : _ Patience_diff.Range.t list) =
-diff --git a/lib/app/vendored/patdiff/lib/src/compare_core.ml b/lib/app/vendored/patdiff/lib/src/compare_core.ml
-index fafb201..8b40d09 100644
---- a/lib/app/vendored/patdiff/lib/src/compare_core.ml
-+++ b/lib/app/vendored/patdiff/lib/src/compare_core.ml
-@@ -1,5 +1,6 @@
- open! Core
- open! Import
-+module Unix = Core_unix
- 
- let lines_of_contents contents =
-   let lines = Array.of_list (String.split_lines contents) in
-@@ -100,6 +101,7 @@ let compare_lines (config : Configuration.t) ?prev_diff ?next_diff ~prev ~next (
-         ~big_enough:line_big_enough
-         ~prev
-         ~next
-+        ()
-     | Some prog ->
-       let compare x y =
-         let cmd = sprintf "%s %S %S" prog x y in
-@@ -116,7 +118,7 @@ let compare_lines (config : Configuration.t) ?prev_diff ?next_diff ~prev ~next (
-           let compare = compare
-         end)
-       in
--      P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next
-+      P.get_hunks ~transform ~context ~big_enough:line_big_enough ~prev ~next ()
-   in
-   let hunks =
-     match config.float_tolerance with
-@@ -361,7 +363,7 @@ let rec diff_dirs_internal (config : Configuration.t) ~prev_dir ~next_dir ~file_
-       | None -> Fn.const true
-       | Some file_filter -> file_filter
-     in
--    Sys.ls_dir (File_name.real_name_exn dir)
-+    Sys_unix.ls_dir (File_name.real_name_exn dir)
-     |> List.filter ~f:(fun x ->
-       let x = File_name.real_name_exn dir ^/ x in
-       match Unix.stat x with
-diff --git a/lib/app/vendored/patdiff/lib/src/compare_core.mli b/lib/app/vendored/patdiff/lib/src/compare_core.mli
-index e919512..caa8dcb 100644
---- a/lib/app/vendored/patdiff/lib/src/compare_core.mli
-+++ b/lib/app/vendored/patdiff/lib/src/compare_core.mli
-@@ -1,5 +1,6 @@
- open! Core
- open! Import
-+module Unix = Core_unix
- 
- val diff_files
-   :  Configuration.t
-diff --git a/lib/app/vendored/patdiff/lib/src/configuration.ml b/lib/app/vendored/patdiff/lib/src/configuration.ml
-index 6879daa..7d59706 100644
---- a/lib/app/vendored/patdiff/lib/src/configuration.ml
-+++ b/lib/app/vendored/patdiff/lib/src/configuration.ml
-@@ -481,7 +481,7 @@ let rec load_exn' ~set config_file =
-        | Error _another_exn -> raise exn
-        | Ok c ->
-          (let new_file = config_file ^ ".new" in
--          match Sys.file_exists new_file with
-+          match Sys_unix.file_exists new_file with
-           | `Yes | `Unknown -> ()
-           | `No ->
-             (try Sexp.save_hum new_file (On_disk.V1.sexp_of_t c) with
-@@ -564,7 +564,7 @@ let get_config ?filename () =
-       (* ~/.patdiff exists *)
-       Option.bind (Sys.getenv "HOME") ~f:(fun home ->
-         let f = home ^/ ".patdiff" in
--        match Sys.file_exists f with
-+        match Sys_unix.file_exists f with
-         | `Yes -> Some f
-         | `No | `Unknown -> None)
-   in
-diff --git a/lib/app/vendored/patdiff/lib/src/dune b/lib/app/vendored/patdiff/lib/src/dune
-index 007acad..b6a0f80 100644
---- a/lib/app/vendored/patdiff/lib/src/dune
-+++ b/lib/app/vendored/patdiff/lib/src/dune
-@@ -1,4 +1,13 @@
--(library (name patdiff) (public_name comby.patdiff)
-- (libraries core_kernel.composition_infix core core.linux_ext comby.patdiff_kernel
-+(library
-+ (name patdiff)
-+ (public_name comby.patdiff)
-+ (libraries
-+  core_kernel.composition_infix
-+  core
-+  core_unix
-+  core_unix.linux_ext
-+  core_unix.sys_unix
-+  comby.patdiff_kernel
-   patience_diff)
-- (preprocess (pps ppx_jane)))
-+ (preprocess
-+  (pps ppx_jane)))
-diff --git a/lib/app/vendored/patdiff/lib/src/html_output.ml b/lib/app/vendored/patdiff/lib/src/html_output.ml
-index 3d08f91..93ae8af 100644
---- a/lib/app/vendored/patdiff/lib/src/html_output.ml
-+++ b/lib/app/vendored/patdiff/lib/src/html_output.ml
-@@ -1,5 +1,6 @@
- open! Core
- open! Import
-+module Unix = Core_unix
- 
- include Patdiff_kernel.Html_output.Private.Make (struct
-     let mtime file =
-diff --git a/lib/kernel/match/dune b/lib/kernel/match/dune
-index 03b120a..4d48b61 100644
---- a/lib/kernel/match/dune
-+++ b/lib/kernel/match/dune
-@@ -1,6 +1,12 @@
- (library
--  (name match)
--  (public_name comby-kernel.match)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_deriving.eq ppx_sexp_conv ppx_deriving_yojson))
--  (libraries core_kernel yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
-+ (name match)
-+ (public_name comby-kernel.match)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving.eq ppx_sexp_conv ppx_deriving_yojson))
-+ (libraries
-+  core_kernel
-+  yojson
-+  ppx_deriving_yojson
-+  ppx_deriving_yojson.runtime))
-diff --git a/lib/kernel/matchers/alpha.ml b/lib/kernel/matchers/alpha.ml
-index d6116f7..7d16171 100644
---- a/lib/kernel/matchers/alpha.ml
-+++ b/lib/kernel/matchers/alpha.ml
-@@ -13,20 +13,11 @@ module R = MakeRegexp(Regexp)
- let configuration_ref = ref (Configuration.create ())
- let weaken_delimiter_hole_matching = false
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
--let debug_hole =
--  match Sys.getenv "DEBUG_COMBY_HOLE" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug_hole = Sys.getenv "DEBUG_COMBY_HOLE" |> Option.is_some
- 
--let debug_position =
--  match Sys.getenv "DEBUG_COMBY_POS" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug_position = Sys.getenv "DEBUG_COMBY_POS" |> Option.is_some
- 
- let f _ = return Types.Unit
- 
-@@ -147,7 +138,7 @@ module Make (Lang : Types.Language.S) (Meta : Types.Metasyntax.S) (Ext : Types.E
-         ]
-       >>= fun _ -> f Types.Unit
- 
--    let sequence_chain (plist : ('c, Match.t) parser sexp_list) : ('c, Match.t) parser =
-+    let sequence_chain (plist : ('c, Match.t) parser list) : ('c, Match.t) parser =
-       List.fold plist ~init:(return Types.Unit) ~f:(>>)
- 
-     let with_debug_matcher s tag =
-@@ -745,7 +736,7 @@ module Make (Lang : Types.Language.S) (Meta : Types.Metasyntax.S) (Ext : Types.E
-     let hole_parser ?at_depth sort dimension =
-       let open Types.Hole in
-       let hole_parser =
--        let open Polymorphic_compare in
-+        let open Poly in
-         List.fold ~init:[] hole_parsers ~f:(fun acc (sort', parser) -> if sort' = sort then parser::acc else acc)
-       in
-       let skip_signal hole = skip (string "_signal_hole") |>> fun () -> Types.Hole hole in
-diff --git a/lib/kernel/matchers/dune b/lib/kernel/matchers/dune
-index 12ed326..4625458 100644
---- a/lib/kernel/matchers/dune
-+++ b/lib/kernel/matchers/dune
-@@ -1,6 +1,18 @@
- (library
--  (name matchers)
--  (public_name comby-kernel.matchers)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_here ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
--  (libraries comby-kernel.replacement comby-kernel.parsers comby-kernel.match comby-kernel.vangstrom core_kernel mparser mparser-pcre re yojson ppx_deriving_yojson))
-+ (name matchers)
-+ (public_name comby-kernel.matchers)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_here ppx_sexp_conv ppx_sexp_message ppx_deriving_yojson))
-+ (libraries
-+  comby-kernel.replacement
-+  comby-kernel.parsers
-+  comby-kernel.match
-+  comby-kernel.vangstrom
-+  core_kernel
-+  mparser
-+  mparser-pcre
-+  re
-+  yojson
-+  ppx_deriving_yojson))
-diff --git a/lib/kernel/matchers/evaluate.ml b/lib/kernel/matchers/evaluate.ml
-index 9ea71a0..4f63ab6 100644
---- a/lib/kernel/matchers/evaluate.ml
-+++ b/lib/kernel/matchers/evaluate.ml
-@@ -3,10 +3,7 @@ open Core_kernel
- open Match
- open Types.Ast
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- type result = bool * Match.environment option
- 
-@@ -102,7 +99,7 @@ let apply
-           |> Option.some
-       in
-       List.find_map cases ~f:(fun (template, case_expression) -> evaluate template case_expression)
--      |> Option.value_map ~f:ident ~default:(false, Some env)
-+      |> Option.value_map ~f:Fn.id ~default:(false, Some env)
- 
-     (* rewrite ... { ... } *)
-     | Rewrite (Template t, (match_template, rewrite_template)) ->
-diff --git a/lib/kernel/matchers/omega.ml b/lib/kernel/matchers/omega.ml
-index 61cc69a..3445307 100644
---- a/lib/kernel/matchers/omega.ml
-+++ b/lib/kernel/matchers/omega.ml
-@@ -32,15 +32,9 @@ let push_source_ref : string ref = ref ""
- 
- let filepath_ref : string option ref = ref None
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
--let rewrite =
--  match Sys.getenv "REWRITE" with
--  | exception Not_found -> false
--  | _ -> true
-+let rewrite = Sys.getenv "REWRITE" |> Option.is_some
- 
- let actual = Buffer.create 10
- 
-@@ -540,7 +534,7 @@ module Make (Language : Types.Language.S) (Meta : Metasyntax.S) (Ext : External.
- 
-     let hole_parser sort dimension : (production * 'a) t t =
-       let hole_parser = (* This must be fold, can't be find *)
--        let open Polymorphic_compare in
-+        let open Poly in
-         List.fold ~init:[] Template.Matching.hole_parsers ~f:(fun acc (sort', parser) ->
-             if sort' = sort then parser::acc else acc)
-       in
-diff --git a/lib/kernel/matchers/preprocess.ml b/lib/kernel/matchers/preprocess.ml
-index 84f3ed0..b6d10e7 100644
---- a/lib/kernel/matchers/preprocess.ml
-+++ b/lib/kernel/matchers/preprocess.ml
-@@ -1,9 +1,6 @@
- open Core_kernel
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- let append_rule (module Parser : Types.Rule.S) rule parent_rule =
-   let open Option in
-diff --git a/lib/kernel/matchers/regexp.ml b/lib/kernel/matchers/regexp.ml
-index ef0bd59..906820b 100644
---- a/lib/kernel/matchers/regexp.ml
-+++ b/lib/kernel/matchers/regexp.ml
-@@ -3,7 +3,7 @@ open Vangstrom
- let debug =
-   match Sys.getenv "DEBUG_COMBY" with
-   | exception Not_found -> false
--  | _ -> true
-+  | (_ : string) -> true
- 
- module type Regexp_engine_intf = sig
-   type t
-diff --git a/lib/kernel/matchers/rewrite.ml b/lib/kernel/matchers/rewrite.ml
-index 32c4740..545cba5 100644
---- a/lib/kernel/matchers/rewrite.ml
-+++ b/lib/kernel/matchers/rewrite.ml
-@@ -4,10 +4,7 @@ open Core_kernel
- open Match
- open Replacement
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- let counter =
-   let uuid_for_id_counter = ref 0 in
-@@ -46,24 +43,24 @@ let parse_first_label ?(metasyntax = Metasyntax.default_metasyntax) template =
-   in
-   parse_string ~consume:All parser template
-   |> function
--  | Ok label -> List.find_map label ~f:ident
-+  | Ok label -> List.find_map label ~f:Fn.id
-   | Error _ -> None
- 
- let substitute_fresh
-     ?(metasyntax = Metasyntax.default_metasyntax)
-     ?(fresh = counter)
-     template =
--  let label_table = String.Table.create () in
-+  let label_table = Hashtbl.create (module String) in
-   let template_ref = ref template in
-   let current_label_ref = ref (parse_first_label ~metasyntax !template_ref) in
-   while Option.is_some !current_label_ref do
-     let label = Option.value_exn !current_label_ref in
-     let id =
--      match String.Table.find label_table label with
-+      match Hashtbl.find label_table label with
-       | Some id -> id
-       | None ->
-         let id = fresh () in
--        if String.(label <> "") then String.Table.add_exn label_table ~key:label ~data:id;
-+        if String.(label <> "") then Hashtbl.add_exn label_table ~key:label ~data:id;
-         id
-     in
-     let left, right = replacement_sentinel metasyntax in
-diff --git a/lib/kernel/matchers/template.ml b/lib/kernel/matchers/template.ml
-index 423a07f..136236c 100644
---- a/lib/kernel/matchers/template.ml
-+++ b/lib/kernel/matchers/template.ml
-@@ -4,10 +4,7 @@ open Core_kernel
- open Match
- open Types.Template
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- module Make (Metasyntax : Types.Metasyntax.S) (External : Types.External.S) : Types.Template.S = struct
- 
-diff --git a/lib/kernel/parsers/dune b/lib/kernel/parsers/dune
-index 28b020c..0cc1fa5 100644
---- a/lib/kernel/parsers/dune
-+++ b/lib/kernel/parsers/dune
-@@ -1,6 +1,8 @@
- (library
--  (name parsers)
--  (public_name comby-kernel.parsers)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_sexp_conv))
--  (libraries core_kernel comby-kernel.vangstrom mparser))
-+ (name parsers)
-+ (public_name comby-kernel.parsers)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_sexp_conv))
-+ (libraries core_kernel comby-kernel.vangstrom mparser))
-diff --git a/lib/kernel/replacement/dune b/lib/kernel/replacement/dune
-index 3e62de6..485b716 100644
---- a/lib/kernel/replacement/dune
-+++ b/lib/kernel/replacement/dune
-@@ -1,6 +1,13 @@
- (library
--  (name replacement)
--  (public_name comby-kernel.replacement)
--  (instrumentation (backend bisect_ppx))
--  (preprocess (pps ppx_deriving_yojson))
--  (libraries comby-kernel.match core_kernel yojson ppx_deriving_yojson ppx_deriving_yojson.runtime))
-+ (name replacement)
-+ (public_name comby-kernel.replacement)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving_yojson))
-+ (libraries
-+  comby-kernel.match
-+  core_kernel
-+  yojson
-+  ppx_deriving_yojson
-+  ppx_deriving_yojson.runtime))
-diff --git a/lib/semantic/dune b/lib/semantic/dune
-index 9a244d3..186a2ed 100644
---- a/lib/semantic/dune
-+++ b/lib/semantic/dune
-@@ -1,11 +1,8 @@
- (library
--   (name comby_semantic)
--   (public_name comby-semantic)
--   (instrumentation (backend bisect_ppx))
--   (preprocess (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
--   (libraries
--      core_kernel
--      lwt
--      cohttp
--      cohttp-lwt-unix
--      yojson))
-+ (name comby_semantic)
-+ (public_name comby-semantic)
-+ (instrumentation
-+  (backend bisect_ppx))
-+ (preprocess
-+  (pps ppx_deriving.show ppx_deriving.eq ppx_sexp_conv))
-+ (libraries core_kernel lwt cohttp cohttp-lwt-unix yojson))
-diff --git a/lib/semantic/lsif.ml b/lib/semantic/lsif.ml
-index 49747bc..d6b3e19 100644
---- a/lib/semantic/lsif.ml
-+++ b/lib/semantic/lsif.ml
-@@ -3,10 +3,7 @@ open Lwt
- open Cohttp
- open Cohttp_lwt_unix
- 
--let debug =
--  match Sys.getenv "DEBUG_COMBY" with
--  | exception Not_found -> false
--  | _ -> true
-+let debug = Sys.getenv "DEBUG_COMBY" |> Option.is_some
- 
- module Formatting = struct
-   type t =
-diff --git a/src/dune b/src/dune
-index 444a5a3..f006195 100644
---- a/src/dune
-+++ b/src/dune
-@@ -1,10 +1,17 @@
- (executables
-- (libraries comby core ppx_deriving_yojson ppx_deriving_yojson.runtime
--    (select if_hack_parallel.ml from
--      (hack_parallel -> if_hack_parallel.available.ml)
--      (!hack_parallel -> if_hack_parallel.unavailable.ml))
-- )
-- (preprocess (pps ppx_deriving_yojson ppx_let ppx_deriving.show ppx_sexp_conv))
-+ (libraries
-+  comby
-+  core
-+  core_unix.command_unix
-+  ppx_deriving_yojson
-+  ppx_deriving_yojson.runtime
-+  (select
-+   if_hack_parallel.ml
-+   from
-+   (hack_parallel -> if_hack_parallel.available.ml)
-+   (!hack_parallel -> if_hack_parallel.unavailable.ml)))
-+ (preprocess
-+  (pps ppx_deriving_yojson ppx_let ppx_deriving.show ppx_sexp_conv))
-  (modules main if_hack_parallel)
-  (modes byte exe)
-  (names main))
-@@ -20,4 +27,5 @@
- (install
-  (package comby)
-  (section bin)
-- (files (main.exe as comby)))
-+ (files
-+  (main.exe as comby)))
-diff --git a/src/main.ml b/src/main.ml
-index 1def81d..79af76b 100644
---- a/src/main.ml
-+++ b/src/main.ml
-@@ -1,4 +1,5 @@
- open Core
-+module Unix = Core_unix
- open Command.Let_syntax
- 
- open Comby_kernel
-@@ -47,7 +48,7 @@ let substitute_environment_only_and_exit metasyntax_path anonymous_arguments jso
-     match metasyntax_path with
-     | None -> Matchers.Metasyntax.default_metasyntax
-     | Some metasyntax_path ->
--      match Sys.file_exists metasyntax_path with
-+      match Sys_unix.file_exists metasyntax_path with
-       | `No | `Unknown ->
-         Format.eprintf "Could not open file: %s@." metasyntax_path;
-         exit 1
-@@ -95,7 +96,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
-     and verbose = flag "verbose" no_arg ~doc:(Format.sprintf "Log to %s" verbose_out_file)
-     and rule = flag "rule" (optional_with_default "where true" string) ~doc:"rule Apply rules to matches."
-     and match_timeout = flag "timeout" (optional_with_default 3 int) ~doc:"seconds Set match timeout on a source. Default: 3 seconds"
--    and target_directory = flag "directory" ~aliases:["d"] (optional_with_default (Sys.getcwd ()) string) ~doc:(Format.sprintf "path Run recursively on files in a directory relative to the root. Default is current directory: %s" @@ Sys.getcwd ())
-+    and target_directory = flag "directory" ~aliases:["d"] (optional_with_default (Sys_unix.getcwd ()) string) ~doc:(Format.sprintf "path Run recursively on files in a directory relative to the root. Default is current directory: %s" @@ Sys_unix.getcwd ())
-     and directory_depth = flag "depth" (optional int) ~doc:"n Depth to recursively descend into directories"
-     and templates = flag "templates" ~aliases:["config"; "configuration"] (optional (Arg_type.comma_separated string)) ~doc:"paths CSV of directories containing templates, or TOML configuration files"
-     and file_filters = flag "extensions" ~aliases:["e"; "file-extensions"; "f"] (optional (Arg_type.comma_separated string)) ~doc:"extensions Comma-separated extensions to include, like \".go\" or \".c,.h\". It is just a file suffix, so you can use it to filter file names like \"main.go\". The extension will be used to infer a matcher, unless -custom-matcher or -matcher is specified"
-@@ -147,7 +148,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
-       | l ->
-         List.map l ~f:(fun pattern ->
-             if String.contains pattern '/' then
--              match Filename.realpath pattern with
-+              match Filename_unix.realpath pattern with
-               | exception Unix.Unix_error _ ->
-                 Format.eprintf
-                   "No such file or directory: %s. Comby interprets \
-@@ -204,7 +205,7 @@ let base_command_parameters : (unit -> 'result) Command.Param.t =
-     let omega = omega || omega_env in
-     let fast_offset_conversion_env = Option.is_some @@ Sys.getenv "FAST_OFFSET_CONVERSION_COMBY" in
-     let fast_offset_conversion = fast_offset_conversion_env || fast_offset_conversion in
--    let arch = Unix.Utsname.machine (Core.Unix.uname ()) in
-+    let arch = Unix.Utsname.machine (Unix.uname ()) in
-     let compute_mode = match sequential, parany, arch with
-       | true, _, _ -> `Sequential
-       | _, true, _
-@@ -304,7 +305,7 @@ let parse_comby_dot_file () =
- 
- let () =
-   If_hack_parallel.check_entry_point ();
--  Command.run default_command ~version:"1.8.1" ~extend:(fun _ ->
--      match Sys.file_exists ".comby" with
-+  Command_unix.run default_command ~version:"1.8.1" ~extend:(fun _ ->
-+      match Sys_unix.file_exists ".comby" with
-       | `Yes -> parse_comby_dot_file ()
-       | _ -> [])
-diff --git a/test/alpha/dune b/test/alpha/dune
-index d7e5532..020677c 100644
---- a/test/alpha/dune
-+++ b/test/alpha/dune
-@@ -1,17 +1,14 @@
- (library
-  (name alpha_test_integration)
-  (package comby)
-- (modules
--  test_special_matcher_cases
--  test_substring_disabled)
-+ (modules test_special_matcher_cases test_substring_disabled)
-  (inline_tests)
-- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-- (libraries
--  comby
--  cohttp-lwt-unix
--  core
--  camlzip))
-+ (preprocess
-+  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-+ (libraries comby cohttp-lwt-unix core camlzip))
- 
- (alias
--(name runtest)
--(deps (source_tree example) (source_tree example/src/.ignore-me)))
-+ (name runtest)
-+ (deps
-+  (source_tree example)
-+  (source_tree example/src/.ignore-me)))
-diff --git a/test/common/dune b/test/common/dune
-index 6851f2e..bc3c055 100644
---- a/test/common/dune
-+++ b/test/common/dune
-@@ -36,16 +36,14 @@
-   test_regex_holes
-   test_template_constraints
-   test_custom_metasyntax
--  test_rewrite_attributes
--  )
-+  test_rewrite_attributes)
-  (inline_tests)
-- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-- (libraries
--  comby
--  cohttp-lwt-unix
--  core
--  camlzip))
-+ (preprocess
-+  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-+ (libraries comby cohttp-lwt-unix core camlzip))
- 
- (alias
--(name runtest)
--(deps (source_tree example) (source_tree example/src/.ignore-me)))
-+ (name runtest)
-+ (deps
-+  (source_tree example)
-+  (source_tree example/src/.ignore-me)))
-diff --git a/test/common/test_cli.ml b/test/common/test_cli.ml
-index 3606367..d5d0c0b 100644
---- a/test/common/test_cli.ml
-+++ b/test/common/test_cli.ml
-@@ -1,7 +1,10 @@
- open Core
- open Camlzip
- 
-+module Filename = Filename_unix
-+module Sys = Sys_unix
- module Time = Core_kernel.Time_ns.Span
-+module Unix = Core_unix
- 
- let binary_path = "../../../../comby"
- 
-diff --git a/test/common/test_cli_helper.ml b/test/common/test_cli_helper.ml
-index 5791ee6..18372ae 100644
---- a/test/common/test_cli_helper.ml
-+++ b/test/common/test_cli_helper.ml
-@@ -1,6 +1,7 @@
- open Core
- 
- module Time = Core_kernel.Time_ns.Span
-+module Unix = Core_unix
- 
- let binary_path = "../../../../comby"
- 
-diff --git a/test/omega/dune b/test/omega/dune
-index 3b31a7e..bf68dcb 100644
---- a/test/omega/dune
-+++ b/test/omega/dune
-@@ -2,20 +2,19 @@
-  (name omega_test_integration)
-  (package comby)
-  (modules
--;
--; TODO
--;
-+  ;
-+  ; TODO
-+  ;
-   test_optional_holes
-   test_special_matcher_cases
-   test_substring_disabled)
-  (inline_tests)
-- (preprocess (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-- (libraries
--  comby
--  cohttp-lwt-unix
--  core
--  camlzip))
-+ (preprocess
-+  (pps ppx_expect ppx_sexp_message ppx_deriving_yojson))
-+ (libraries comby cohttp-lwt-unix core camlzip))
- 
- (alias
--(name runtest)
--(deps (source_tree example) (source_tree example/src/.ignore-me)))
-+ (name runtest)
-+ (deps
-+  (source_tree example)
-+  (source_tree example/src/.ignore-me)))
diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
deleted file mode 100644
index b8571d58018d..000000000000
--- a/pkgs/development/tools/comby/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  ocamlPackages,
-  fetchFromGitHub,
-  lib,
-  zlib,
-  pkg-config,
-  cacert,
-  gmp,
-  libev,
-  autoconf,
-  sqlite,
-  stdenv,
-}:
-let
-  mkCombyPackage =
-    {
-      pname,
-      extraBuildInputs ? [ ],
-      extraNativeInputs ? [ ],
-      preBuild ? "",
-    }:
-    ocamlPackages.buildDunePackage rec {
-      inherit pname preBuild;
-      version = "1.8.1";
-      duneVersion = "3";
-      minimalOCamlVersion = "4.08.1";
-      doCheck = true;
-
-      src = fetchFromGitHub {
-        owner = "comby-tools";
-        repo = "comby";
-        rev = version;
-        sha256 = "sha256-yQrfSzJgJm0OWJxhxst2XjZULIVHeEfPMvMIwH7BYDc=";
-      };
-
-      patches = [ ./comby.patch ];
-
-      nativeBuildInputs = extraNativeInputs;
-
-      buildInputs = [
-        ocamlPackages.core
-        ocamlPackages.core_kernel
-        ocamlPackages.ocaml_pcre
-        ocamlPackages.mparser
-        ocamlPackages.mparser-pcre
-        ocamlPackages.angstrom
-        ocamlPackages.ppx_deriving
-        ocamlPackages.ppx_deriving_yojson
-        ocamlPackages.ppx_sexp_conv
-        ocamlPackages.ppx_sexp_message
-      ]
-      ++ extraBuildInputs;
-
-      nativeCheckInputs = [ cacert ];
-
-      meta = {
-        description = "Tool for searching and changing code structure";
-        mainProgram = "comby";
-        license = lib.licenses.asl20;
-        homepage = "https://comby.dev";
-        broken = true; # Not compatible with ocamlPackages.tar ≥ 3
-      };
-    };
-
-  combyKernel = mkCombyPackage { pname = "comby-kernel"; };
-  combySemantic = mkCombyPackage {
-    pname = "comby-semantic";
-    extraBuildInputs = [ ocamlPackages.cohttp-lwt-unix ];
-  };
-in
-mkCombyPackage {
-  pname = "comby";
-
-  # tests have to be removed before building otherwise installPhase will fail
-  # cli tests expect a path to the built binary
-  preBuild = ''
-    substituteInPlace test/common/dune \
-      --replace "test_cli_list" "" \
-      --replace "test_cli_helper" "" \
-      --replace "test_cli" ""
-    rm test/common/{test_cli_list,test_cli_helper,test_cli}.ml
-  '';
-
-  extraBuildInputs = [
-    zlib
-    gmp
-    libev
-    sqlite
-    ocamlPackages.shell # This input must appear before `parany` or any other input that propagates `ocamlnet`
-    ocamlPackages.lwt
-    ocamlPackages.patience_diff
-    ocamlPackages.toml
-    ocamlPackages.cohttp-lwt-unix
-    ocamlPackages.textutils
-    ocamlPackages.jst-config
-    ocamlPackages.parany
-    ocamlPackages.conduit-lwt-unix
-    ocamlPackages.lwt_react
-    ocamlPackages.tar-unix
-    ocamlPackages.tls
-    ocamlPackages.ppx_jane
-    ocamlPackages.ppx_expect
-    ocamlPackages.dune-configurator
-    combyKernel
-    combySemantic
-  ]
-  ++ (
-    if !stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isAarch64 then
-      [ ocamlPackages.hack_parallel ]
-    else
-      [ ]
-  );
-
-  extraNativeInputs = [
-    autoconf
-    pkg-config
-  ];
-
-}
diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
deleted file mode 100644
index 74b046f75557..000000000000
--- a/pkgs/development/tools/misc/coccinelle/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  ocamlPackages,
-  pkg-config,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "coccinelle";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    repo = "coccinelle";
-    rev = finalAttrs.version;
-    owner = "coccinelle";
-    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
-  };
-
-  nativeBuildInputs = with ocamlPackages; [
-    autoreconfHook
-    pkg-config
-    ocaml
-    findlib
-    menhir
-  ];
-
-  buildInputs = with ocamlPackages; [
-    ocaml_pcre
-    parmap
-    pyml
-    stdcompat
-  ];
-
-  strictDeps = true;
-
-  postPatch = ''
-    # Ensure dependencies from Nixpkgs are picked up.
-    rm -rf bundles/
-  '';
-
-  meta = {
-    description = "Program to apply semantic patches to C code";
-    longDescription = ''
-      Coccinelle is a program matching and transformation engine which
-      provides the language SmPL (Semantic Patch Language) for
-      specifying desired matches and transformations in C code.
-      Coccinelle was initially targeted towards performing collateral
-      evolutions in Linux.  Such evolutions comprise the changes that
-      are needed in client code in response to evolutions in library
-      APIs, and may include modifications such as renaming a function,
-      adding a function argument whose value is somehow
-      context-dependent, and reorganizing a data structure.  Beyond
-      collateral evolutions, Coccinelle is successfully used (by us
-      and others) for finding and fixing bugs in systems code.
-    '';
-
-    homepage = "https://coccinelle.gitlabpages.inria.fr/website/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-})
diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
deleted file mode 100644
index 3590f482aab9..000000000000
--- a/pkgs/tools/misc/wyrd/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  makeWrapper,
-  ocamlPackages,
-  remind,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wyrd";
-  version = "1.7.4";
-
-  src = fetchFromGitLab {
-    owner = "wyrd-calendar";
-    repo = "wyrd";
-    tag = finalAttrs.version;
-    hash = "sha256-9HCwc4yrBi0D+fv7vOPstxN1tqqNyGRgpkce1uLVxTg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    ocamlPackages.findlib
-    ocamlPackages.ocaml
-    ocamlPackages.odoc
-  ];
-
-  buildInputs = [
-    ocamlPackages.camlp-streams
-    ocamlPackages.curses
-    ocamlPackages.yojson
-    remind
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/wyrd" \
-      --prefix PATH : "${lib.makeBinPath [ remind ]}"
-  '';
-
-  meta = {
-    description = "Text-based front-end to Remind";
-    longDescription = ''
-      Wyrd is a text-based front-end to Remind, a sophisticated
-      calendar and alarm program. Remind's power lies in its
-      programmability, and Wyrd does not hide this capability behind
-      flashy GUI dialogs. Rather, Wyrd is designed to make you more
-      efficient at editing your reminder files directly.
-    '';
-    homepage = "https://gitlab.com/wyrd-calendar/wyrd";
-    downloadPage = "https://gitlab.com/wyrd-calendar/wyrd";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.prikhi ];
-    platforms = lib.platforms.unix;
-    mainProgram = "wyrd";
-  };
-})
diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
deleted file mode 100644
index 1a5521f0555e..000000000000
--- a/pkgs/tools/typesetting/tex/advi/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  fetchurl,
-  lib,
-  makeWrapper,
-  writeShellScriptBin,
-  ghostscriptX,
-  ocamlPackages,
-  texliveMedium,
-  which,
-}:
-
-let
-  # simplified fake-opam edited from tweag's opam-nix
-  fake-opam = writeShellScriptBin "opam" ''
-    case "$1 $2" in
-      "config var")
-        case "$3" in
-          man) echo "$out/share/man";;
-          etc) echo "$out/etc";;
-          doc) echo "$out/share/doc";;
-          share) echo "$out/share";;
-          prefix) echo "$out";;
-          *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
-        esac;;
-      *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
-    esac
-  '';
-
-  # texlive currently does not symlink kpsexpand
-  kpsexpand = writeShellScriptBin "kpsexpand" ''
-    exec kpsetool -v
-  '';
-in
-ocamlPackages.buildDunePackage rec {
-  pname = "advi";
-  version = "2.0.0";
-
-  minimalOCamlVersion = "4.11";
-
-  src = fetchurl {
-    url = "http://advi.inria.fr/advi-${version}.tar.gz";
-    hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace ./Makefile \
-      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
-      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
-    substituteInPlace ./src/discover.sh \
-      --replace 'gs_path=$(which gs)' 'gs_path=${ghostscriptX}/bin/gs'
-  '';
-
-  duneVersion = "3";
-
-  nativeBuildInputs = [
-    fake-opam
-    kpsexpand
-    makeWrapper
-    texliveMedium
-    which
-  ];
-  buildInputs = with ocamlPackages; [
-    camlimages
-    ghostscriptX
-    graphics
-  ];
-
-  # install additional files (such as man pages)
-  preInstall = ''
-    make install
-  '';
-
-  # TODO: redirect /share/advi/tex/latex to tex output compatible with texlive.combine
-  # (requires patching check() in advi-latex-files)
-
-  meta = {
-    homepage = "http://advi.inria.fr/";
-    description = "Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX";
-    license = lib.licenses.lgpl21Only;
-    maintainers = [ lib.maintainers.xworld21 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f864001a47cc..19d77b4c2276 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1740,10 +1740,6 @@ with pkgs;
 
   ### TOOLS/TYPESETTING/TEX
 
-  advi = callPackage ../tools/typesetting/tex/advi {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
   latex2mathml = with python3Packages; toPythonApplication latex2mathml;
@@ -3495,10 +3491,6 @@ with pkgs;
   # https://github.com/NixOS/nixpkgs/issues/227327
   wafHook = waf.hook;
 
-  wyrd = callPackage ../tools/misc/wyrd {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   # A minimal xar is needed to break an infinite recursion between macfuse-stubs and xar.
   # It is also needed to reduce the amount of unnecessary stuff in the Darwin bootstrap.
   xarMinimal = callPackage ../by-name/xa/xar/package.nix { e2fsprogs = null; };
@@ -3643,10 +3635,6 @@ with pkgs;
   clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
   libcxxStdenv = if stdenv.hostPlatform.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
 
-  comby = callPackage ../development/tools/comby {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   inherit (coqPackages_9_0) compcert;
 
   corretto11 = javaPackages.compiler.corretto11;
@@ -4494,10 +4482,6 @@ with pkgs;
   open-watcom-v2-full = wrapWatcom open-watcom-v2-full-unwrapped { };
   open-watcom-bin = wrapWatcom open-watcom-bin-unwrapped { };
 
-  rml = callPackage ../development/compilers/rml {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
@@ -4602,11 +4586,6 @@ with pkgs;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
-  teyjus = callPackage ../development/compilers/teyjus {
-    inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
-    stdenv = gcc14Stdenv;
-  };
-
   vcard = python3Packages.toPythonApplication python3Packages.vcard;
 
   inherit (callPackage ../development/compilers/vala { })
@@ -5533,10 +5512,6 @@ with pkgs;
     ];
   };
 
-  coccinelle = callPackage ../development/tools/misc/coccinelle {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   credstash = with python3Packages; toPythonApplication credstash;
 
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
@@ -6330,10 +6305,6 @@ with pkgs;
     glibc32 = pkgsi686Linux.buildPackages.glibc;
   };
 
-  glsurf = callPackage ../applications/science/math/glsurf {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14_unsafe_string;
-  };
-
   gmime2 = callPackage ../development/libraries/gmime/2.nix { };
   gmime3 = callPackage ../development/libraries/gmime/3.nix { };
   gmime = gmime2;
@@ -9480,10 +9451,6 @@ with pkgs;
 
   hyperglot = with python3Packages; toPythonApplication hyperglot;
 
-  jackline = callPackage ../applications/networking/instant-messengers/jackline {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
   pinboard = with python3Packages; toPythonApplication pinboard;
@@ -9793,10 +9760,6 @@ with pkgs;
 
   minitube = kdePackages.callPackage ../applications/video/minitube { };
 
-  mldonkey = callPackage ../applications/networking/p2p/mldonkey {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
   };
@@ -9996,10 +9959,6 @@ with pkgs;
 
   openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
 
-  orpie = callPackage ../applications/misc/orpie {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
 
   pantalaimon-headless = callPackage ../applications/networking/instant-messengers/pantalaimon {
@@ -10497,10 +10456,6 @@ with pkgs;
 
   gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
 
-  virt-top = callPackage ../applications/virtualization/virt-top {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   virtualbox = libsForQt5.callPackage ../applications/virtualization/virtualbox {
     stdenv = stdenv_32bit;
 
@@ -11388,10 +11343,6 @@ with pkgs;
 
   ### SCIENCE/LOGIC
 
-  abella = callPackage ../applications/science/logic/abella {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_12;
-  };
-
   inherit
     (callPackage ./rocq-packages.nix {
       inherit (ocaml-ng)
@@ -11465,14 +11416,6 @@ with pkgs;
     coq
     ;
 
-  cubicle = callPackage ../applications/science/logic/cubicle {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
-  ekrhyper = callPackage ../applications/science/logic/ekrhyper {
-    ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
-  };
-
   eprover-ho = eprover.override { enableHO = true; };
 
   giac-with-xcas = giac.override { enableGUI = true; };
@@ -11487,22 +11430,6 @@ with pkgs;
 
   lean3 = lean;
 
-  leo2 = callPackage ../applications/science/logic/leo2 {
-    inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
-  };
-
-  prooftree = callPackage ../applications/science/logic/prooftree {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_12;
-  };
-
-  satallax = callPackage ../applications/science/logic/satallax {
-    inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
-  };
-
-  statverif = callPackage ../applications/science/logic/statverif {
-    ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
-  };
-
   why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
 
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
@@ -11600,10 +11527,6 @@ with pkgs;
 
   gplates = libsForQt5.callPackage ../applications/science/misc/gplates { };
 
-  megam = callPackage ../applications/science/misc/megam {
-    inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
-  };
-
   spyder = with python3.pkgs; toPythonApplication spyder;
 
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip {
@@ -11912,10 +11835,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  sail-riscv = callPackage ../applications/virtualization/sail-riscv {
-    inherit (ocamlPackages) sail;
-  };
-
   mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
 
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
