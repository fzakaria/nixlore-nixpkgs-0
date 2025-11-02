From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.pyannote-audio: cleanup
Date: Sun, 02 Nov 2025 15:28:55 +0000
Message-ID: <457825.patch.298c1dad1d82@nixpkgs.nixlore.dev>
In-Reply-To: <457825@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825/commits/298c1dad1d827a0acc822e54dd72b6e3825d1f5a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyannote-audio/default.nix | 48 ++++++++++---------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-audio/default.nix b/pkgs/development/python-modules/pyannote-audio/default.nix
index cb84291abbc4..3d7f4c5ea2ec 100644
--- a/pkgs/development/python-modules/pyannote-audio/default.nix
+++ b/pkgs/development/python-modules/pyannote-audio/default.nix
@@ -1,31 +1,36 @@
 {
   lib,
-  asteroid-filterbanks,
   buildPythonPackage,
-  einops,
   fetchFromGitHub,
+
+  # build-system
+  pyscaffold,
+  setuptools,
+
+  # dependencies
+  asteroid-filterbanks,
+  einops,
   huggingface-hub,
-  hydra-core,
   numpy,
   omegaconf,
   pyannote-core,
   pyannote-database,
   pyannote-metrics,
   pyannote-pipeline,
-  pyscaffold,
-  pythonOlder,
   pytorch-lightning,
   pytorch-metric-learning,
   rich,
   semver,
-  setuptools,
   soundfile,
   speechbrain,
   tensorboardx,
-  torch-audiomentations,
   torch,
+  torch-audiomentations,
   torchaudio,
   torchmetrics,
+
+  # optional-dependencies
+  hydra-core,
   typer,
 }:
 
@@ -34,23 +39,14 @@ buildPythonPackage rec {
   version = "3.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-audio";
     tag = version;
-    hash = "sha256-NnwJJasObePBYWBnuVzOLFz2eqOHoOA6W5CzAEpkDV4=";
     fetchSubmodules = true;
+    hash = "sha256-NnwJJasObePBYWBnuVzOLFz2eqOHoOA6W5CzAEpkDV4=";
   };
 
-  pythonRelaxDeps = [ "torchaudio" ];
-
-  build-system = [
-    pyscaffold
-    setuptools
-  ];
-
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace-fail "pyscaffold>=3.2a0,<3.3a0" "pyscaffold"
@@ -58,15 +54,25 @@ buildPythonPackage rec {
       --replace-fail "lightning" "pytorch-lightning"
   '';
 
+  build-system = [
+    pyscaffold
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "torchaudio"
+  ];
   dependencies = [
     asteroid-filterbanks
     einops
     huggingface-hub
+    numpy
     omegaconf
     pyannote-core
     pyannote-database
     pyannote-metrics
     pyannote-pipeline
+    pytorch-lightning
     pytorch-metric-learning
     rich
     semver
@@ -77,8 +83,6 @@ buildPythonPackage rec {
     torch-audiomentations
     torchaudio
     torchmetrics
-    numpy
-    pytorch-lightning
   ];
 
   optional-dependencies = {
@@ -90,11 +94,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyannote.audio" ];
 
-  meta = with lib; {
+  meta = {
     description = "Neural building blocks for speaker diarization: speech activity detection, speaker change detection, overlapped speech detection, speaker embedding";
     homepage = "https://github.com/pyannote/pyannote-audio";
-    changelog = "https://github.com/pyannote/pyannote-audio/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
+    changelog = "https://github.com/pyannote/pyannote-audio/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
