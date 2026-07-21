From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speech-to-phrase: init at 1.4.3
Date: Tue, 21 Jul 2026 15:14:47 +0000
Message-ID: <544252.patch.ad38c1687f85@nixpkgs.nixlore.dev>
In-Reply-To: <544252@nixpkgs.nixlore.dev>
References: <544252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544252/commits/ad38c1687f8598ed5baa2c990317cc798cc99edf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/speech-to-phrase/fix-stdout.diff       |  13 ++
 pkgs/by-name/sp/speech-to-phrase/package.nix  | 138 ++++++++++++++++
 .../sp/speech-to-phrase/stt-onlyprobs.nix     | 148 ++++++++++++++++++
 3 files changed, 299 insertions(+)
 create mode 100644 pkgs/by-name/sp/speech-to-phrase/fix-stdout.diff
 create mode 100644 pkgs/by-name/sp/speech-to-phrase/package.nix
 create mode 100644 pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix

diff --git a/pkgs/by-name/sp/speech-to-phrase/fix-stdout.diff b/pkgs/by-name/sp/speech-to-phrase/fix-stdout.diff
new file mode 100644
index 000000000000..e99623109bdc
--- /dev/null
+++ b/pkgs/by-name/sp/speech-to-phrase/fix-stdout.diff
@@ -0,0 +1,13 @@
+diff --git a/speech_to_phrase/train_kaldi.py b/speech_to_phrase/train_kaldi.py
+index 9608407..c1bcb3e 100644
+--- a/speech_to_phrase/train_kaldi.py
++++ b/speech_to_phrase/train_kaldi.py
+@@ -327,7 +327,7 @@ async def _create_fuzzy_fst(fst: Fst, train_dir: Path, tools: SpeechTools) -> No
+             "--keep_isymbols=true",
+             "--keep_osymbols=true",
+             shlex.quote(str(text_fuzzy_fst_path)),
+-            "-",
++            "/dev/stdout",
+         ],
+         [
+             "fstarcsort",
diff --git a/pkgs/by-name/sp/speech-to-phrase/package.nix b/pkgs/by-name/sp/speech-to-phrase/package.nix
new file mode 100644
index 000000000000..b06aba166def
--- /dev/null
+++ b/pkgs/by-name/sp/speech-to-phrase/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  bash,
+  callPackage,
+  diffutils,
+  fetchFromGitHub,
+  gawk,
+  gzip,
+  home-assistant,
+  kaldi,
+  opengrm-ngram,
+  perl,
+  phonetisaurus,
+  runCommand,
+}:
+
+let
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "OHF-voice";
+    repo = "speech-to-phrase";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-1Yj4cxFxBQdhytl8YTDbjC44veRNmLhwiRZEhsVcfS4=";
+  };
+
+  stt-onlyprobs = callPackage ./stt-onlyprobs.nix { inherit src version; };
+
+  tools = runCommand "speech-to-phrase-tools" { } ''
+    mkdir -p $out/kaldi
+    ln -s ${kaldi}/{bin,lib} $out/kaldi
+    cp -r ${kaldi}/share/kaldi/egs/wsj/s5/{steps,utils} $out/kaldi
+    ln -s ${kaldi} $out/openfst
+
+    ln -s ${opengrm-ngram} $out/opengrm
+    # The binary phonetisaurus in the download identifies itself as phonetisaurus-g2pfst when run with --help
+    ln -s ${lib.getExe' phonetisaurus "phonetisaurus-g2pfst"} $out/phonetisaurus
+    ln -s ${lib.getExe stt-onlyprobs} $out/stt_onlyprobs
+  '';
+
+  inherit (home-assistant) python3Packages;
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "speech-to-phrase";
+  inherit version src;
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  patches = [
+    # ERROR: Fst::Write: Can't open file: -
+    ./fix-stdout.diff
+  ];
+
+  postPatch = ''
+    # allow us to load the home-assistant token securely
+    substituteInPlace speech_to_phrase/__main__.py \
+      --replace-fail 'import argparse' 'import argparse; import os' \
+      --replace-fail '"--hass-token", required=True' ' "--hass-token", default=os.environ.get("HASS_TOKEN")'
+
+    # flags in opensft changed semantics
+    substituteInPlace speech_to_phrase/{transcribe_coqui_stt.py,transcribe_kaldi.py} \
+      --replace-fail "--project_type=output" "--project_output=true"
+  '';
+
+  pythonRelaxDeps = true;
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    hassil
+    pyring-buffer
+    pysilero-vad
+    pyyaml
+    regex
+    ruamel-yaml
+    unicode-rbnf
+    wyoming
+  ];
+
+  pythonImportsCheck = [ "speech_to_phrase" ];
+
+  postFixup = ''
+    buildPythonPath "$out ''${pythonPath[*]}"
+    # we must add way to many scripting tools to PATH to contains kaldi's scripting hell
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/speech-to-phrase \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          diffutils
+          gawk
+          gzip
+          kaldi
+          perl
+          python3Packages.python
+        ]
+      } \
+      --prefix PYTHONPATH : "$program_PYTHONPATH" \
+      --add-flags "-m speech_to_phrase" \
+      --add-flags "--tools-dir ${tools}"
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    home-assistant.intents
+    kaldi
+    opengrm-ngram # for ngrammake
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+    voluptuous
+  ];
+
+  enabledTestPaths = [
+    "tests"
+  ];
+
+  disabledTestPaths = [
+    # requires connecting to huggingface.co
+    "tests/test_transcribe.py"
+
+    # maybe https://github.com/OHF-Voice/speech-to-phrase/pull/129 ?
+    "tests/test_validate_yaml.py::test_validate_sentences[de]"
+
+    # broke with Home-Assistant 2026.7
+    "tests/test_recognize.py::test_recognize"
+  ];
+
+  meta = {
+    changelog = "https://github.com/OHF-Voice/speech-to-phrase/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/OHF-Voice/speech-to-phrase";
+    description = "Fast and personalized local speech-to-text";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    mainProgram = "speech-to-phrase";
+  };
+})
diff --git a/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix b/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix
new file mode 100644
index 000000000000..5ba23843cb28
--- /dev/null
+++ b/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix
@@ -0,0 +1,148 @@
+{
+  src,
+  version,
+
+  abseil-cpp,
+  cmake,
+  cpuinfo,
+  eigen,
+  fetchFromGitHub,
+  fp16,
+  lib,
+  stdenv,
+}:
+
+let
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/farmhash.cmake#L22
+  farmhash = fetchFromGitHub {
+    name = "farmhash-source";
+    owner = "google";
+    repo = "farmhash";
+    rev = "0d859a811870d10f53a594927d0d0b97573ad06d";
+    hash = "sha256-J0AhHVOvPFT2SqvQ+evFiBoVfdHthZSBXzAhUepARfA=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/fft2d.cmake#L22
+  fft2d = fetchFromGitHub {
+    name = "fft2d-source";
+    owner = "petewarden";
+    repo = "OouraFFT";
+    tag = "v1.0";
+    hash = "sha256-mkG6jWuMVzCB433qk2wW/HPA9vp/LivPTDa2c0hFir4=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/flatbuffers.cmake#L22
+  flatbuffers = fetchFromGitHub {
+    name = "flatbuffers-source";
+    owner = "google";
+    repo = "flatbuffers";
+    tag = "v1.12.0";
+    hash = "sha256-L1B5Y/c897Jg9fGwT2J3+vaXsZ+lfXnskp8Gto1p/Tg=";
+  };
+
+  # https://github.com/google/XNNPACK/blob/11b2812d64e49bab9b6c489f79067fc94e69db9f/cmake/DownloadFXdiv.cmake#L14
+  fxdiv = fetchFromGitHub {
+    name = "fxdiv-source";
+    owner = "Maratyszcza";
+    repo = "FXdiv";
+    rev = "b408327ac2a15ec3e43352421954f5b1967701d1";
+    hash = "sha256-BEjscsejYVhRxDAmah5DT3+bglp8G5wUTTYL7+HjWds=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/gemmlowp.cmake#L22
+  gemmlowp = fetchFromGitHub {
+    name = "gemmlowp-source";
+    owner = "google";
+    repo = "gemmlowp";
+    rev = "fda83bdc38b118cc6b56753bd540caa49e570745";
+    hash = "sha256-tE+w72sfudZXWyMxG6CGMqXYswve57/cpvwrketEd+k=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/neon2sse.cmake#L22
+  neon2sse = fetchFromGitHub {
+    name = "neon2sse-source";
+    owner = "intel";
+    repo = "ARM_NEON_2_x86_SSE";
+    rev = "6315d3c5007e6c209eb77abae4deece4978d8dbc";
+    hash = "sha256-wlaraZ4Ga/J2pRo7yQmAI1Wfu57Jg1kWe2LFP4qB5uY=";
+  };
+
+  # https://github.com/google/XNNPACK/blob/11b2812d64e49bab9b6c489f79067fc94e69db9f/cmake/DownloadPThreadPool.cmake#L14
+  pthreadpool = fetchFromGitHub {
+    name = "pthreadpool-source";
+    owner = "Maratyszcza";
+    repo = "pthreadpool";
+    rev = "545ebe9f225aec6dca49109516fac02e973a3de2";
+    hash = "sha256-sBpMElc8kUYV6EfLD+OmrZZzeN6NDdu3U4/cInAny7M=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/ruy.cmake#L22
+  ruy = fetchFromGitHub {
+    name = "ruy-source";
+    owner = "google";
+    repo = "ruy";
+    rev = "e6c1b8dc8a8b00ee74e7268aac8b18d7260ab1ce";
+    hash = "sha256-OF0Bp29ftiCpulc2n/SojamJZa4ufneWseD+Ib2GC84=";
+  };
+
+  # https://github.com/coqui-ai/tensorflow/blob/f8242ebc005f6195b67d58349724e608d4fe45da/tensorflow/lite/tools/cmake/modules/xnnpack.cmake#L22
+  xnnpack = fetchFromGitHub {
+    name = "xnnpack-source";
+    owner = "google";
+    repo = "XNNPACK";
+    rev = "11b2812d64e49bab9b6c489f79067fc94e69db9f";
+    hash = "sha256-YWP6YfwHBppfamz+aAs4rTMu6yvPifGYBsGNoWHoCOg=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "stt_onlyprobs";
+  inherit version src;
+
+  sourceRoot = "${src.name}/coqui_stt/src";
+
+  postPatch = ''
+    # let tensorflow patch in the eigen source code
+    cp -r ${eigen.src}/ ../../../eigen
+    chmod -R +w ../../../eigen ../tensorflow
+
+    sed -e '1i #include <cstdint>' -i alphabet.cc ../tensorflow/tensorflow/lite/kernels/internal/spectrogram.cc
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") # would need to be patched in flatbuffers
+
+    # Tensorflow
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL-CPP" "${abseil-cpp.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CLOG" "${cpuinfo.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CPUINFO" "${cpuinfo.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_EIGEN" "/build/eigen")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FARMHASH" "${farmhash}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FFT2D" "${fft2d}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FLATBUFFERS" "${flatbuffers}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GEMMLOWP" "${gemmlowp}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NEON2SSE" "${neon2sse}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RUY" "${ruy}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_XNNPACK" "${xnnpack}")
+
+    # XNNPACK
+    (lib.cmakeFeature "FP16_SOURCE_DIR" "${fp16.src}")
+    (lib.cmakeFeature "FXDIV_SOURCE_DIR" "${fxdiv}")
+    (lib.cmakeFeature "PTHREADPOOL_SOURCE_DIR" "${pthreadpool}")
+  ];
+
+  # Required for abseil-cpp, setting CMAKE_CXX_STANDARD to 17 did not work
+  NIX_CFLAGS_COMPILE = "-std=c++17";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp stt_onlyprobs $out/bin
+  '';
+
+  meta = {
+    mainProgram = "stt_onlyprobs";
+    license = lib.licenses.mpl20;
+    platforms = [ "x86_64-linux" ];
+  };
+}
