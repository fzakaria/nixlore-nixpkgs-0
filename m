From: "Richard Dinga" <dinga92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fsl-{base,armawrap,utils,znzlib,cprob,newnifti,miscmaths,newimage,meshclass,avwutils,bet2}: init
Date: Tue, 14 Apr 2026 13:46:10 +0000
Message-ID: <509978.patch.ef1621326397@nixpkgs.nixlore.dev>
In-Reply-To: <509978@nixpkgs.nixlore.dev>
References: <509978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509978/commits/ef1621326397de5159faab7ee2cfd5b0b3d73dc9
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsl-armawrap/package.nix  | 46 ++++++++++++
 pkgs/by-name/fs/fsl-avwutils/package.nix  | 74 +++++++++++++++++++
 pkgs/by-name/fs/fsl-base/package.nix      | 52 ++++++++++++++
 pkgs/by-name/fs/fsl-bet2/package.nix      | 86 +++++++++++++++++++++++
 pkgs/by-name/fs/fsl-cprob/package.nix     | 51 ++++++++++++++
 pkgs/by-name/fs/fsl-meshclass/package.nix | 65 +++++++++++++++++
 pkgs/by-name/fs/fsl-miscmaths/package.nix | 61 ++++++++++++++++
 pkgs/by-name/fs/fsl-newimage/package.nix  | 63 +++++++++++++++++
 pkgs/by-name/fs/fsl-newnifti/package.nix  | 55 +++++++++++++++
 pkgs/by-name/fs/fsl-utils/package.nix     | 55 +++++++++++++++
 pkgs/by-name/fs/fsl-znzlib/package.nix    | 59 ++++++++++++++++
 11 files changed, 667 insertions(+)
 create mode 100644 pkgs/by-name/fs/fsl-armawrap/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-avwutils/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-base/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-bet2/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-cprob/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-meshclass/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-miscmaths/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-newimage/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-newnifti/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-utils/package.nix
 create mode 100644 pkgs/by-name/fs/fsl-znzlib/package.nix

diff --git a/pkgs/by-name/fs/fsl-armawrap/package.nix b/pkgs/by-name/fs/fsl-armawrap/package.nix
new file mode 100644
index 000000000000..6c318d05b58a
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-armawrap/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  armadillo,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-armawrap";
+  version = "0.7.0";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "armawrap";
+    rev = finalAttrs.version;
+    hash = "sha256-I13c2WtwV4rT63T9iP6VkVQ5uw9i2Sh9sfL797xBw7Y=";
+  };
+
+  buildInputs = [ fsl-base armadillo ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/include
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Armadillo wrapper library used by FSL";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/armawrap";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-avwutils/package.nix b/pkgs/by-name/fs/fsl-avwutils/package.nix
new file mode 100644
index 000000000000..25cf78c51710
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-avwutils/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  fsl-armawrap,
+  fsl-cprob,
+  fsl-newnifti,
+  fsl-znzlib,
+  fsl-miscmaths,
+  fsl-newimage,
+  nlohmann_json,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-avwutils";
+  version = "2209.6";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "avwutils";
+    rev = finalAttrs.version;
+    hash = "sha256-qtvVuERT+oqiAx1BY/o7jv7hZ+a0ILw+kO52XgYpmlQ=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-armawrap
+    fsl-cprob
+    fsl-newnifti
+    fsl-znzlib
+    fsl-miscmaths
+    fsl-newimage
+    nlohmann_json
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/avwutils $out/bin
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    for f in $out/bin/fslval $out/bin/fslinfo $out/bin/fslsize $out/bin/fslchpixdim \
+              $out/bin/fsledithd $out/bin/fslmodhd $out/bin/fslreorient2std $out/bin/fslswapdim; do
+      [ -f "$f" ] && sed -i 's|''${FSLDIR}/bin/||g; s|\$FSLDIR/bin/||g' "$f" || true
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL image utilities including fslmaths, fslstats and fslhd";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/avwutils";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-base/package.nix b/pkgs/by-name/fs/fsl-base/package.nix
new file mode 100644
index 000000000000..be268e5d0af8
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-base/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  tcl,
+  tk,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-base";
+  version = "2604.1";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "base";
+    rev = finalAttrs.version;
+    hash = "sha256-fvElyS3udWurzpI3XZkFJUu4GFc6pJLA7h0KZfp9eJI=";
+  };
+
+  buildInputs = [ tcl tk ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/config $out/etc $out/share $out/bin
+    cp -r config/* $out/config/
+    cp -r etc/*    $out/etc/
+    cp -r share/*  $out/share/
+    cp -r bin/*    $out/bin/
+    substituteInPlace $out/config/buildSettings.mk \
+      --replace-fail 'MKDIR   ?= /bin/mkdir' 'MKDIR   ?= mkdir' \
+      --replace-fail 'RM      ?= /bin/rm'    'RM      ?= rm'    \
+      --replace-fail 'CP      ?= /bin/cp'    'CP      ?= cp'    \
+      --replace-fail 'MV      ?= /bin/mv'    'MV      ?= mv'    \
+      --replace-fail 'CHMOD   ?= /bin/chmod' 'CHMOD   ?= chmod'
+    sed -i "s|\''${FSLDIR}/bin/wish|${tk}/bin/wish|g"   $out/bin/fslwish
+    sed -i "s|\''${FSLDIR}/bin/tclsh|${tcl}/bin/tclsh|g" $out/bin/fsltclsh
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL base configuration and Makefile infrastructure";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/base";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-bet2/package.nix b/pkgs/by-name/fs/fsl-bet2/package.nix
new file mode 100644
index 000000000000..c22d9fa6499c
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-bet2/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  bc,
+  fsl-base,
+  fsl-utils,
+  fsl-armawrap,
+  fsl-cprob,
+  fsl-newnifti,
+  fsl-znzlib,
+  fsl-miscmaths,
+  fsl-newimage,
+  fsl-meshclass,
+  fsl-avwutils,
+  python3Packages,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-bet2";
+  version = "2111.9";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "bet2";
+    rev = finalAttrs.version;
+    hash = "sha256-9KI/gvEzfUER1YvxAu2z6TEIgQlaGNu2OWMi5PzUueI=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-armawrap
+    fsl-cprob
+    fsl-newnifti
+    fsl-znzlib
+    fsl-miscmaths
+    fsl-newimage
+    fsl-meshclass
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    rm -f $out/bin/Bet $out/bin/Bet_gui
+    sed -i 's|''${FSLDIR}/bin/||g' $out/bin/bet
+    sed -i 's|\$FSLDIR/bin/||g'    $out/bin/bet
+    sed -i 's|/bin/rm |rm |g'      $out/bin/bet
+    wrapProgram $out/bin/bet \
+      --set-default FSLOUTPUTTYPE NIFTI_GZ \
+      --set-default FSLDIR ${fsl-base} \
+      --prefix PATH : ${lib.makeBinPath [ fsl-avwutils bc python3Packages.fslpy ]} \
+      --prefix PATH : $out/bin
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL Brain Extraction Tool";
+    homepage = "https://fsl.fmrib.ox.ac.uk/fsl/fslwiki/BET";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    mainProgram = "bet";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-cprob/package.nix b/pkgs/by-name/fs/fsl-cprob/package.nix
new file mode 100644
index 000000000000..11e666415d08
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-cprob/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-cprob";
+  version = "2111.0";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "cprob";
+    rev = finalAttrs.version;
+    hash = "sha256-wsnYbpmIIWNOHC4Ev30xdPAeKIv4YxWEfWxIE8267NQ=";
+  };
+
+  buildInputs = [
+    fsl-base
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/cprob
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Probability distributions library (part of FSL)";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/cprob";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-meshclass/package.nix b/pkgs/by-name/fs/fsl-meshclass/package.nix
new file mode 100644
index 000000000000..ee4600fba97f
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-meshclass/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  fsl-armawrap,
+  fsl-cprob,
+  fsl-newnifti,
+  fsl-znzlib,
+  fsl-miscmaths,
+  fsl-newimage,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-meshclass";
+  version = "2111.0";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "meshclass";
+    rev = finalAttrs.version;
+    hash = "sha256-ALpAVSHijfiCI8vvAdPgzWSGXyw2zTMBz0SHj5EzAs8=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-armawrap
+    fsl-cprob
+    fsl-newnifti
+    fsl-znzlib
+    fsl-miscmaths
+    fsl-newimage
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/meshclass $out/bin
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL mesh class library";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/meshclass";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-miscmaths/package.nix b/pkgs/by-name/fs/fsl-miscmaths/package.nix
new file mode 100644
index 000000000000..f00777a504aa
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-miscmaths/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  fsl-armawrap,
+  fsl-cprob,
+  fsl-newnifti,
+  fsl-znzlib,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-miscmaths";
+  version = "2412.6";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "miscmaths";
+    rev = finalAttrs.version;
+    hash = "sha256-aZLrhyUtYNJIacoj61ekR4pJEzfv6VGpDGDmut5XS/0=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-armawrap
+    fsl-cprob
+    fsl-newnifti
+    fsl-znzlib
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/miscmaths
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Miscellaneous maths library (part of FSL)";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/miscmaths";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-newimage/package.nix b/pkgs/by-name/fs/fsl-newimage/package.nix
new file mode 100644
index 000000000000..25f0f42957b9
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-newimage/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  fsl-armawrap,
+  fsl-cprob,
+  fsl-newnifti,
+  fsl-znzlib,
+  fsl-miscmaths,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-newimage";
+  version = "2601.0";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "newimage";
+    rev = finalAttrs.version;
+    hash = "sha256-b+q98F1KsOlAnpV84SZuhy61Q6rO4pjuOmiwSxUYEFs=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-armawrap
+    fsl-cprob
+    fsl-newnifti
+    fsl-znzlib
+    fsl-miscmaths
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/newimage
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL image data structure library";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/newimage";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-newnifti/package.nix b/pkgs/by-name/fs/fsl-newnifti/package.nix
new file mode 100644
index 000000000000..b613eaeda4c6
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-newnifti/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  fsl-znzlib,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-newnifti";
+  version = "5.0.0";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "newnifti";
+    rev = finalAttrs.version;
+    hash = "sha256-vtboEezMrdg3ZnCWjFYB06X7p6rgTXnz+BbTU4OWE4s=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    fsl-znzlib
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/NewNifti
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "NIfTI-2 image I/O library (part of FSL)";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/newnifti";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-utils/package.nix b/pkgs/by-name/fs/fsl-utils/package.nix
new file mode 100644
index 000000000000..6be6f0dc21af
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-utils/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-armawrap,
+  armadillo,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-utils";
+  version = "2412.6";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "utils";
+    rev = finalAttrs.version;
+    hash = "sha256-XfLEEzBHjvva3rBTgJSrIxbKnVA0caiYgttCk5EDs5s=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-armawrap
+    armadillo
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/utils
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "FSL utilities library";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/utils";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fs/fsl-znzlib/package.nix b/pkgs/by-name/fs/fsl-znzlib/package.nix
new file mode 100644
index 000000000000..31d472b30114
--- /dev/null
+++ b/pkgs/by-name/fs/fsl-znzlib/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fsl-base,
+  fsl-utils,
+  zlib,
+  bzip2,
+  zstd,
+  blas,
+  lapack,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fsl-znzlib";
+  version = "2511.3";
+
+  src = fetchFromGitLab {
+    domain = "git.fmrib.ox.ac.uk";
+    owner = "fsl";
+    repo = "znzlib";
+    rev = finalAttrs.version;
+    hash = "sha256-DE1j6vg2Emie1pXAWEyAgOQbgbFVmMXzVfO4J23mcLQ=";
+  };
+
+  buildInputs = [
+    fsl-base
+    fsl-utils
+    zlib
+    bzip2
+    zstd
+    blas
+    lapack
+  ];
+
+  buildPhase = ''
+    export FSLDIR=${fsl-base}
+    export FSLCONFDIR=${fsl-base}/config
+    export FSLDEVDIR=$out
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include/znzlib
+    make FSLDEVDIR=$out install
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ZNZ compressed file I/O library (part of FSL)";
+    homepage = "https://git.fmrib.ox.ac.uk/fsl/znzlib";
+    license = lib.licenses.fmribSoftwareLibrary;
+    maintainers = with lib.maintainers; [ dinga92 ];
+    platforms = lib.platforms.linux;
+  };
+})
