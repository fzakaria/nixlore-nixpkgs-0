From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piper-{tts, train}: move to by-name
Date: Thu, 24 Jul 2025 09:34:05 +0000
Message-ID: <428003.patch.5ddb0a51e667@nixpkgs.nixlore.dev>
In-Reply-To: <428003@nixpkgs.nixlore.dev>
References: <428003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428003/commits/5ddb0a51e667ddff7e2c9979a35ae11225f81ba2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper-train/package.nix | 52 +++++++++++++++++
 pkgs/by-name/pi/piper-tts/package.nix   | 76 +++++++++++++++++++++++++
 pkgs/tools/audio/piper/default.nix      | 76 -------------------------
 pkgs/tools/audio/piper/train.nix        | 52 -----------------
 pkgs/top-level/all-packages.nix         |  3 -
 5 files changed, 128 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/pi/piper-train/package.nix
 create mode 100644 pkgs/by-name/pi/piper-tts/package.nix
 delete mode 100644 pkgs/tools/audio/piper/default.nix
 delete mode 100644 pkgs/tools/audio/piper/train.nix

diff --git a/pkgs/by-name/pi/piper-train/package.nix b/pkgs/by-name/pi/piper-train/package.nix
new file mode 100644
index 000000000000..fa781ca4ab2d
--- /dev/null
+++ b/pkgs/by-name/pi/piper-train/package.nix
@@ -0,0 +1,52 @@
+{
+  piper-tts,
+  python3,
+}:
+
+let
+  python = python3;
+in
+
+python.pkgs.buildPythonPackage {
+  inherit (piper-tts) version src;
+
+  pname = "piper-train";
+  format = "setuptools";
+
+  sourceRoot = "${piper-tts.src.name}/src/python";
+
+  nativeBuildInputs = with python.pkgs; [
+    cython
+  ];
+
+  postBuild = ''
+    make -C piper_train/vits/monotonic_align
+  '';
+
+  postInstall = ''
+    export MONOTONIC_ALIGN=$out/${python.sitePackages}/piper_train/vits/monotonic_align/monotonic_align
+    mkdir -p $MONOTONIC_ALIGN
+    cp -v ./piper_train/vits/monotonic_align/piper_train/vits/monotonic_align/core.*.so $MONOTONIC_ALIGN/
+  '';
+
+  propagatedBuildInputs = with python.pkgs; [
+    espeak-phonemizer
+    librosa
+    numpy
+    onnxruntime
+    piper-phonemize
+    pytorch-lightning
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "piper_train"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = piper-tts.meta // {
+    # requires torch<2, pytorch-lightning~=1.7
+    broken = true;
+  };
+}
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
new file mode 100644
index 000000000000..7e7782e81328
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # build time
+  cmake,
+  pkg-config,
+
+  # runtime
+  fmt,
+  onnxruntime,
+  pcaudiolib,
+  piper-phonemize,
+  spdlog,
+
+  # tests
+  piper-train,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "piper-tts";
+  version = "2023.11.14-2";
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "piper";
+    tag = finalAttrs.version;
+    hash = "sha256-3ynWyNcdf1ffU3VoDqrEMrm5Jo5Zc5YJcVqwLreRCsI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DFMT_DIR=${fmt}"
+    "-DSPDLOG_DIR=${spdlog.src}"
+    "-DPIPER_PHONEMIZE_DIR=${piper-phonemize}"
+  ];
+
+  buildInputs = [
+    onnxruntime
+    pcaudiolib
+    piper-phonemize
+    piper-phonemize.espeak-ng
+    spdlog
+  ];
+
+  env.NIX_CFLAGS_COMPILE = builtins.toString [
+    "-isystem ${lib.getDev piper-phonemize}/include/piper-phonemize"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m 0755 piper $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit piper-train;
+  };
+
+  meta = {
+    changelog = "https://github.com/rhasspy/piper/releases/tag/v${finalAttrs.version}";
+    description = "Fast, local neural text to speech system";
+    homepage = "https://github.com/rhasspy/piper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "piper";
+  };
+})
diff --git a/pkgs/tools/audio/piper/default.nix b/pkgs/tools/audio/piper/default.nix
deleted file mode 100644
index deb718b916ae..000000000000
--- a/pkgs/tools/audio/piper/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # build time
-  cmake,
-  pkg-config,
-
-  # runtime
-  fmt,
-  onnxruntime,
-  pcaudiolib,
-  piper-phonemize,
-  spdlog,
-
-  # tests
-  piper-train,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "piper";
-  version = "2023.11.14-2";
-
-  src = fetchFromGitHub {
-    owner = "rhasspy";
-    repo = "piper";
-    tag = finalAttrs.version;
-    hash = "sha256-3ynWyNcdf1ffU3VoDqrEMrm5Jo5Zc5YJcVqwLreRCsI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    "-DFMT_DIR=${fmt}"
-    "-DSPDLOG_DIR=${spdlog.src}"
-    "-DPIPER_PHONEMIZE_DIR=${piper-phonemize}"
-  ];
-
-  buildInputs = [
-    onnxruntime
-    pcaudiolib
-    piper-phonemize
-    piper-phonemize.espeak-ng
-    spdlog
-  ];
-
-  env.NIX_CFLAGS_COMPILE = builtins.toString [
-    "-isystem ${lib.getDev piper-phonemize}/include/piper-phonemize"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -m 0755 piper $out/bin
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit piper-train;
-  };
-
-  meta = with lib; {
-    changelog = "https://github.com/rhasspy/piper/releases/tag/v${finalAttrs.version}";
-    description = "Fast, local neural text to speech system";
-    homepage = "https://github.com/rhasspy/piper";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    mainProgram = "piper";
-  };
-})
diff --git a/pkgs/tools/audio/piper/train.nix b/pkgs/tools/audio/piper/train.nix
deleted file mode 100644
index fa781ca4ab2d..000000000000
--- a/pkgs/tools/audio/piper/train.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  piper-tts,
-  python3,
-}:
-
-let
-  python = python3;
-in
-
-python.pkgs.buildPythonPackage {
-  inherit (piper-tts) version src;
-
-  pname = "piper-train";
-  format = "setuptools";
-
-  sourceRoot = "${piper-tts.src.name}/src/python";
-
-  nativeBuildInputs = with python.pkgs; [
-    cython
-  ];
-
-  postBuild = ''
-    make -C piper_train/vits/monotonic_align
-  '';
-
-  postInstall = ''
-    export MONOTONIC_ALIGN=$out/${python.sitePackages}/piper_train/vits/monotonic_align/monotonic_align
-    mkdir -p $MONOTONIC_ALIGN
-    cp -v ./piper_train/vits/monotonic_align/piper_train/vits/monotonic_align/core.*.so $MONOTONIC_ALIGN/
-  '';
-
-  propagatedBuildInputs = with python.pkgs; [
-    espeak-phonemizer
-    librosa
-    numpy
-    onnxruntime
-    piper-phonemize
-    pytorch-lightning
-    torch
-  ];
-
-  pythonImportsCheck = [
-    "piper_train"
-  ];
-
-  doCheck = false; # no tests
-
-  meta = piper-tts.meta // {
-    # requires torch<2, pytorch-lightning~=1.7
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5929c845e691..cc2594cae007 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4094,9 +4094,6 @@ with pkgs;
 
   pfstools = libsForQt5.callPackage ../tools/graphics/pfstools { };
 
-  piper-train = callPackage ../tools/audio/piper/train.nix { };
-  piper-tts = callPackage ../tools/audio/piper { };
-
   phosh = callPackage ../applications/window-managers/phosh { };
 
   phosh-mobile-settings =
