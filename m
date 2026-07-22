From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] vigra: migrate to by-bane
Date: Wed, 22 Jul 2026 18:47:50 +0000
Message-ID: <544639.patch.a54d4d7aecfc@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/a54d4d7aecfc27839432e10184a1bc3a069da3d8
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8c1bfc86cd7d2a8a76b068b5f623bd2a19472ea)
---
 pkgs/by-name/vi/vigra/package.nix            | 92 ++++++++++++++++++++
 pkgs/development/libraries/vigra/default.nix | 92 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/vi/vigra/package.nix
 delete mode 100644 pkgs/development/libraries/vigra/default.nix

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
new file mode 100644
index 000000000000..c095fbf53c01
--- /dev/null
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  fftw,
+  fftwSinglePrec,
+  hdf5,
+  libjpeg,
+  libpng,
+  libtiff,
+  openexr,
+  python3,
+  writeShellScript,
+  jq,
+  nix-update,
+}:
+
+let
+  python = python3.withPackages (py: with py; [ numpy ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vigra";
+  version = "1.12.3";
+
+  src = fetchFromGitHub {
+    owner = "ukoethe";
+    repo = "vigra";
+    tag = "Version-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-pknZHHIIhjfOxdp+qCOOGvo0W5ByTHXRiIQzzN7Z6M4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    boost
+    fftw
+    fftwSinglePrec
+    (hdf5.override {
+      apiVersion = "v110";
+    })
+    libjpeg
+    libpng
+    libtiff
+    openexr
+    python
+  ];
+
+  postPatch = ''
+    chmod +x config/run_test.sh.in
+    patchShebangs --build config/run_test.sh.in
+  '';
+
+  cmakeFlags = [
+    "-DWITH_OPENEXR=1"
+    "-DVIGRANUMPY_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
+    "-DCMAKE_CXX_FLAGS=-fPIC"
+    "-DCMAKE_C_FLAGS=-fPIC"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    tests = {
+      check = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+        doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+      });
+    };
+    updateScript = writeShellScript "update-vigra" ''
+      latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ukoethe/vigra/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed -E 's/Version-([0-9]+)-([0-9]+)-([0-9]+)/\1.\2.\3/')
+      ${lib.getExe nix-update} vigra --version $latestVersion
+    '';
+  };
+
+  meta = {
+    description = "Novel computer vision C++ library with customizable algorithms and data structures";
+    mainProgram = "vigra-config";
+    homepage = "https://hci.iwr.uni-heidelberg.de/vigra";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+      kyehn
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
deleted file mode 100644
index c095fbf53c01..000000000000
--- a/pkgs/development/libraries/vigra/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  cmake,
-  fftw,
-  fftwSinglePrec,
-  hdf5,
-  libjpeg,
-  libpng,
-  libtiff,
-  openexr,
-  python3,
-  writeShellScript,
-  jq,
-  nix-update,
-}:
-
-let
-  python = python3.withPackages (py: with py; [ numpy ]);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vigra";
-  version = "1.12.3";
-
-  src = fetchFromGitHub {
-    owner = "ukoethe";
-    repo = "vigra";
-    tag = "Version-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-pknZHHIIhjfOxdp+qCOOGvo0W5ByTHXRiIQzzN7Z6M4=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    boost
-    fftw
-    fftwSinglePrec
-    (hdf5.override {
-      apiVersion = "v110";
-    })
-    libjpeg
-    libpng
-    libtiff
-    openexr
-    python
-  ];
-
-  postPatch = ''
-    chmod +x config/run_test.sh.in
-    patchShebangs --build config/run_test.sh.in
-  '';
-
-  cmakeFlags = [
-    "-DWITH_OPENEXR=1"
-    "-DVIGRANUMPY_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
-    "-DCMAKE_CXX_FLAGS=-fPIC"
-    "-DCMAKE_C_FLAGS=-fPIC"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    tests = {
-      check = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
-        doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-      });
-    };
-    updateScript = writeShellScript "update-vigra" ''
-      latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ukoethe/vigra/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed -E 's/Version-([0-9]+)-([0-9]+)-([0-9]+)/\1.\2.\3/')
-      ${lib.getExe nix-update} vigra --version $latestVersion
-    '';
-  };
-
-  meta = {
-    description = "Novel computer vision C++ library with customizable algorithms and data structures";
-    mainProgram = "vigra-config";
-    homepage = "https://hci.iwr.uni-heidelberg.de/vigra";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ShamrockLee
-      kyehn
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d91d1df9a8d..a1f287dde8c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7145,8 +7145,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  vigra = callPackage ../development/libraries/vigra { };
-
   vte-gtk4 = vte.override {
     gtkVersion = "4";
   };
