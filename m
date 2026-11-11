From: "Antoine Pietri" <antoine.pietri1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.whisper-timestamped: init at 1.15.9
Date: Wed, 11 Nov 2026 18:56:13 +0000
Message-ID: <586862.patch.d3751d0d156c@nixpkgs.nixlore.dev>
In-Reply-To: <586862@nixpkgs.nixlore.dev>
References: <586862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862/commits/d3751d0d156c4b3fbf5ef8b7430f32d4ff9004ff
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 4 Carbon)
---
 .../whisper-timestamped/default.nix           | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/whisper-timestamped/default.nix

diff --git a/pkgs/development/python-modules/whisper-timestamped/default.nix b/pkgs/development/python-modules/whisper-timestamped/default.nix
new file mode 100644
index 000000000000..9a0c69716eb5
--- /dev/null
+++ b/pkgs/development/python-modules/whisper-timestamped/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cython,
+  dtw-python,
+  openai-whisper,
+
+  # optional-dependencies
+  auditok,
+  onnxruntime,
+  torchaudio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "whisper-timestamped";
+  version = "1.15.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "linto-ai";
+    repo = "whisper-timestamped";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oB835viMRl79SfzxkSuxRVFYv0zwHLeDtykj2HdphYw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cython
+    dtw-python
+    openai-whisper
+  ];
+
+  optional-dependencies = {
+    vad-auditok = [
+      auditok
+    ];
+    vad-silero = [
+      onnxruntime
+      torchaudio
+    ];
+  };
+
+  pythonImportsCheck = [ "whisper_timestamped" ];
+
+  # tests require model downloads
+  doCheck = false;
+
+  meta = {
+    description = "Multilingual automatic speech recognition with word-level timestamps";
+    homepage = "https://github.com/linto-ai/whisper-timestamped";
+    changelog = "https://github.com/linto-ai/whisper-timestamped/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "whisper_timestamped";
+    maintainers = with lib.maintainers; [ seirl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b382788ce2d8..4f80f485b827 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22878,6 +22878,8 @@ self: super: with self; {
 
   whisper = callPackage ../development/python-modules/whisper { };
 
+  whisper-timestamped = callPackage ../development/python-modules/whisper-timestamped { };
+
   whispers = callPackage ../development/python-modules/whispers { };
 
   whisperx = callPackage ../development/python-modules/whisperx {
