From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] raspa: move to by-name
Date: Thu, 21 Aug 2025 16:51:29 +0000
Message-ID: <435614.patch.6faab6e866db@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/6faab6e866db7bb2844113716c5a73c9f21f2307
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../molecular-dynamics/raspa/default.nix      | 79 -------------------
 pkgs/by-name/ra/raspa/package.nix             | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 79 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/science/molecular-dynamics/raspa/default.nix
 create mode 100644 pkgs/by-name/ra/raspa/package.nix

diff --git a/pkgs/applications/science/molecular-dynamics/raspa/default.nix b/pkgs/applications/science/molecular-dynamics/raspa/default.nix
deleted file mode 100644
index 088bc1ef4840..000000000000
--- a/pkgs/applications/science/molecular-dynamics/raspa/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  makeWrapper,
-  fftw,
-  lapack,
-  openblas,
-  runCommandLocal,
-  raspa,
-  raspa-data,
-}:
-stdenv.mkDerivation rec {
-  pname = "raspa";
-  version = "2.0.47";
-
-  src = fetchFromGitHub {
-    owner = "iRASPA";
-    repo = "RASPA2";
-    rev = "v${version}";
-    hash = "sha256-i8Y+pejiOuyPNJto+/0CmRoAnMljCrnDFx8qDh4I/68=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    fftw
-    lapack
-    openblas
-  ];
-
-  # Prepare for the Python binding packaging.
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  preAutoreconf = ''
-    mkdir "m4"
-  '';
-
-  postAutoreconf = ''
-    automake --add-missing
-    autoconf
-  '';
-
-  doCheck = true;
-
-  # Wrap with RASPA_DIR
-  # so that users can run $out/bin/simulate directly
-  # without the need of a `run` script.
-  postInstall = ''
-    wrapProgram "$out/bin/simulate" \
-      --set RASPA_DIR "$out"
-  '';
-
-  passthru.tests.run-an-example = runCommandLocal "raspa-test-run-an-example" { } ''
-    set -eu -o pipefail
-    exampleDir="${raspa-data}/share/raspa/examples/Basic/1_MC_Methane_in_Box"
-    exampleDirWritable="$(basename "$exampleDir")"
-    cp -rT "$exampleDir" "./$exampleDirWritable"
-    chmod u+rw -R "$exampleDirWritable"
-    cd "$exampleDirWritable"
-    ${raspa}/bin/simulate
-    touch "$out"
-  '';
-
-  meta = with lib; {
-    description = "General purpose classical molecular simulation package";
-    homepage = "https://iraspa.org/raspa/";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ ShamrockLee ];
-    mainProgram = "simulate";
-  };
-}
diff --git a/pkgs/by-name/ra/raspa/package.nix b/pkgs/by-name/ra/raspa/package.nix
new file mode 100644
index 000000000000..088bc1ef4840
--- /dev/null
+++ b/pkgs/by-name/ra/raspa/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  makeWrapper,
+  fftw,
+  lapack,
+  openblas,
+  runCommandLocal,
+  raspa,
+  raspa-data,
+}:
+stdenv.mkDerivation rec {
+  pname = "raspa";
+  version = "2.0.47";
+
+  src = fetchFromGitHub {
+    owner = "iRASPA";
+    repo = "RASPA2";
+    rev = "v${version}";
+    hash = "sha256-i8Y+pejiOuyPNJto+/0CmRoAnMljCrnDFx8qDh4I/68=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fftw
+    lapack
+    openblas
+  ];
+
+  # Prepare for the Python binding packaging.
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  preAutoreconf = ''
+    mkdir "m4"
+  '';
+
+  postAutoreconf = ''
+    automake --add-missing
+    autoconf
+  '';
+
+  doCheck = true;
+
+  # Wrap with RASPA_DIR
+  # so that users can run $out/bin/simulate directly
+  # without the need of a `run` script.
+  postInstall = ''
+    wrapProgram "$out/bin/simulate" \
+      --set RASPA_DIR "$out"
+  '';
+
+  passthru.tests.run-an-example = runCommandLocal "raspa-test-run-an-example" { } ''
+    set -eu -o pipefail
+    exampleDir="${raspa-data}/share/raspa/examples/Basic/1_MC_Methane_in_Box"
+    exampleDirWritable="$(basename "$exampleDir")"
+    cp -rT "$exampleDir" "./$exampleDirWritable"
+    chmod u+rw -R "$exampleDirWritable"
+    cd "$exampleDirWritable"
+    ${raspa}/bin/simulate
+    touch "$out"
+  '';
+
+  meta = with lib; {
+    description = "General purpose classical molecular simulation package";
+    homepage = "https://iraspa.org/raspa/";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ShamrockLee ];
+    mainProgram = "simulate";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85be01257a87..7a4c2a655d83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15225,8 +15225,6 @@ with pkgs;
   pari = callPackage ../applications/science/math/pari { };
   gp2c = callPackage ../applications/science/math/pari/gp2c.nix { };
 
-  raspa = callPackage ../applications/science/molecular-dynamics/raspa { };
-
   yacas = libsForQt5.callPackage ../applications/science/math/yacas { };
 
   yacas-gui = yacas.override {
