From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.piano-transcription-inference: drop
Date: Thu, 13 Aug 2026 08:09:21 +0000
Message-ID: <552202.patch.bf55b4a6ed15@nixpkgs.nixlore.dev>
In-Reply-To: <552202@nixpkgs.nixlore.dev>
References: <552202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552202/commits/bf55b4a6ed1577b567c8b6fb5c8a2eda8c31b869
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../piano-transcription-inference/default.nix | 83 -------------------
 .../rocm-modules/release-attrPaths.json       |  1 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 -
 4 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/development/python-modules/piano-transcription-inference/default.nix

diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
deleted file mode 100644
index ee27efa042b5..000000000000
--- a/pkgs/development/python-modules/piano-transcription-inference/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
-  fetchurl,
-  librosa,
-  matplotlib,
-  mido,
-  setuptools,
-  torch,
-  torchlibrosa,
-}:
-
-buildPythonPackage rec {
-  pname = "piano-transcription-inference";
-  version = "0.0.6";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "piano_transcription_inference";
-    inherit version;
-    hash = "sha256-tt0A+bS8rLYUByXwO0E5peD0rNNaaeSSpdH3NOz70jE=";
-  };
-
-  checkpoint = fetchurl {
-    name = "piano-transcription-inference.pth";
-    # The download url can be found in
-    # https://github.com/qiuqiangkong/piano_transcription_inference/blob/master/piano_transcription_inference/inference.py
-    url = "https://zenodo.org/record/4034264/files/CRNN_note_F1%3D0.9677_pedal_F1%3D0.9186.pth?download=1";
-    hash = "sha256-w/qXMHJb9Kdi8cFLyAzVmG6s2gGwJvWkolJc1geHYUE=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    librosa
-    matplotlib
-    mido
-    torch
-    torchlibrosa
-  ];
-
-  patches = [
-    # Fix run against librosa 0.10.0
-    # https://github.com/qiuqiangkong/piano_transcription_inference/pull/14
-    (fetchpatch {
-      url = "https://github.com/qiuqiangkong/piano_transcription_inference/commit/b2d448916be771cd228f709c23c474942008e3e8.patch";
-      hash = "sha256-8O4VtFij//k3fhcbMRz4J8Iz4AdOPLkuk3UTxuCSy8U=";
-    })
-    (fetchpatch {
-      url = "https://github.com/qiuqiangkong/piano_transcription_inference/commit/61443632dc5ea69a072612b6fa3f7da62c96b72c.patch";
-      hash = "sha256-I9+Civ95BnPUX0WQhTU/pGQruF5ctIgkIdxCK+xO3PE=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace piano_transcription_inference/inference.py --replace \
-      "checkpoint_path='{}/piano_transcription_inference_data/note_F1=0.9677_pedal_F1=0.9186.pth'.format(str(Path.home()))" \
-      "checkpoint_path='$out/share/checkpoint.pth'"
-  '';
-
-  postInstall = ''
-    mkdir "$out/share"
-    ln -s "${checkpoint}" "$out/share/checkpoint.pth"
-  '';
-
-  # Project has no tests.
-  # In order to make pythonImportsCheck work, NUMBA_CACHE_DIR env var need to
-  # be set to a writable dir (https://github.com/numba/numba/issues/4032#issuecomment-488102702).
-  # pythonImportsCheck has no pre* hook, use checkPhase to workaround that.
-  checkPhase = ''
-    export NUMBA_CACHE_DIR="$(mktemp -d)"
-  '';
-  pythonImportsCheck = [ "piano_transcription_inference" ];
-
-  meta = {
-    description = "Piano transcription inference package";
-    homepage = "https://github.com/qiuqiangkong/piano_transcription_inference";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ azuwis ];
-  };
-}
diff --git a/pkgs/development/rocm-modules/release-attrPaths.json b/pkgs/development/rocm-modules/release-attrPaths.json
index acd727bde632..d0e8ae8d9a44 100644
--- a/pkgs/development/rocm-modules/release-attrPaths.json
+++ b/pkgs/development/rocm-modules/release-attrPaths.json
@@ -447,7 +447,6 @@
     "python3Packages.petsctools",
     "python3Packages.pettingzoo",
     "python3Packages.pgmpy",
-    "python3Packages.piano-transcription-inference",
     "python3Packages.piper-phonemize",
     "python3Packages.pocket-tts",
     "python3Packages.pomegranate",
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 46a3613e376e..803b9c30e156 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -457,6 +457,7 @@ mapAliases {
   peakrdl = throw "'peakrdl' has been renamed to/replaced by 'peakrdl-cli'"; # added 2026-07-14
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
   percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
+  piano-transcription-inference = throw "'piano-transcription-inference' has been removed, because its upstream repo was archived in 2025."; # added 2026-08-13
   pilight = throw "'pilight' has been removed, because it is unmaintained since 2019 and the integration was removed from Home Assistant."; # added 2026-05-06
   pillow-avif-plugin = throw "'pillow-avif-plugin' has been removed because 'pillow' has native avif support since 11.3"; # added 2025-11-26
   pinecone-client = warnAlias "'pinecone-client' has been renamed to 'pinecone'" pinecone; # added 2026-07-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0f1a6e4fe78..6e0311e550ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13226,10 +13226,6 @@ self: super: with self; {
 
   pi1wire = callPackage ../development/python-modules/pi1wire { };
 
-  piano-transcription-inference =
-    callPackage ../development/python-modules/piano-transcription-inference
-      { };
-
   piccata = callPackage ../development/python-modules/piccata { };
 
   piccolo = callPackage ../development/python-modules/piccolo { };
