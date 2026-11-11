From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ffsubsync: move to python3Packages
Date: Wed, 11 Nov 2026 18:56:11 +0000
Message-ID: <586862.patch.0e50ff23d20b@nixpkgs.nixlore.dev>
In-Reply-To: <586862@nixpkgs.nixlore.dev>
References: <586862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862/commits/0e50ff23d20be2a83b0367986f9fec1069194326
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 4 Carbon)
---
 pkgs/by-name/ff/ffsubsync/package.nix         | 63 +-------------
 .../python-modules/ffsubsync/default.nix      | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 88 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/ffsubsync/default.nix

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index cda799d3a0fb..f34041c55845 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -1,62 +1 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  ffmpeg,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "ffsubsync";
-  version = "0.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "smacke";
-    repo = "ffsubsync";
-    tag = finalAttrs.version;
-    hash = "sha256-n9bYQgbBHGRJl79EiK7pTMDCcbI4ALudZUNc2SU0Wgg=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    auditok
-    charset-normalizer
-    faust-cchardet
-    ffmpeg-python
-    numpy
-    pysubs2
-    chardet
-    rich
-    setuptools
-    six
-    srt
-    tqdm
-    typing-extensions
-    webrtcvad
-  ];
-
-  # webrtcvad provides the same import as upstream's wheel-only dependency.
-  pythonRemoveDeps = [ "webrtcvad-wheels" ];
-
-  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "ffsubsync" ];
-
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${ffmpeg}/bin"
-  ];
-
-  meta = {
-    homepage = "https://github.com/smacke/ffsubsync";
-    description = "Automagically synchronize subtitles with video";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      davinci42
-    ];
-    mainProgram = "ffsubsync";
-  };
-})
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.ffsubsync
diff --git a/pkgs/development/python-modules/ffsubsync/default.nix b/pkgs/development/python-modules/ffsubsync/default.nix
new file mode 100644
index 000000000000..fb65c031213c
--- /dev/null
+++ b/pkgs/development/python-modules/ffsubsync/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  ffmpeg,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  auditok,
+  chardet,
+  charset-normalizer,
+  faust-cchardet,
+  ffmpeg-python,
+  numpy,
+  pysubs2,
+  rich,
+  six,
+  srt,
+  tqdm,
+  typing-extensions,
+  webrtcvad,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ffsubsync";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "smacke";
+    repo = "ffsubsync";
+    tag = finalAttrs.version;
+    hash = "sha256-n9bYQgbBHGRJl79EiK7pTMDCcbI4ALudZUNc2SU0Wgg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    auditok
+    chardet
+    charset-normalizer
+    faust-cchardet
+    ffmpeg-python
+    numpy
+    pysubs2
+    rich
+    setuptools
+    six
+    srt
+    tqdm
+    typing-extensions
+    webrtcvad
+  ];
+
+  # webrtcvad provides the same import as upstream's wheel-only dependency.
+  pythonRemoveDeps = [ "webrtcvad-wheels" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ffsubsync" ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
+  ];
+
+  meta = {
+    homepage = "https://github.com/smacke/ffsubsync";
+    description = "Automagically synchronize subtitles with video";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      davinci42
+    ];
+    mainProgram = "ffsubsync";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7be755c05e25..62b3f4cb7fec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6127,6 +6127,10 @@ self: super: with self; {
 
   ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
 
+  ffsubsync = callPackage ../development/python-modules/ffsubsync {
+    inherit (pkgs) ffmpeg;
+  };
+
   fhirpy = callPackage ../development/python-modules/fhirpy { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
