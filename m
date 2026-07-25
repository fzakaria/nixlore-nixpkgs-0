From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.audiolab: init at 0.5.2
Date: Sat, 25 Jul 2026 23:34:33 +0000
Message-ID: <545786.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
In-Reply-To: <545786@nixpkgs.nixlore.dev>
References: <545786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786/commits/d99e6ace43c23ec035b46762cf71c92e69f981fe
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../python-modules/audiolab/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/audiolab/default.nix

diff --git a/pkgs/development/python-modules/audiolab/default.nix b/pkgs/development/python-modules/audiolab/default.nix
new file mode 100644
index 000000000000..03318aff03a3
--- /dev/null
+++ b/pkgs/development/python-modules/audiolab/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  av,
+  click,
+  humanize,
+  jinja2,
+  requests,
+  smart-open,
+  soundfile,
+  soxr,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "audiolab";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pengzhendong";
+    repo = "audiolab";
+    rev = "5b4fc5fd61921c4751c2311e296ee2c09fdc5e19";
+    hash = "sha256-EW9XKsHWzgaGxgXPaf1vbiQotwemzt03FBMwW4aWZ38=";
+  };
+
+  postPatch = ''
+    echo ${finalAttrs.version} > VERSION
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    av
+    click
+    humanize
+    jinja2
+    requests
+    smart-open
+    soundfile
+    soxr
+  ];
+
+  pythonImportsCheck = [ "audiolab" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python library for audio processing built on top of SoundFile and PyAV";
+    homepage = "https://github.com/pengzhendong/audiolab";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Tenshock ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8517f8a53971..87a7d2caf6b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1577,6 +1577,8 @@ self: super: with self; {
 
   audio-hotplug = callPackage ../development/python-modules/audio-hotplug { };
 
+  audiolab = callPackage ../development/python-modules/audiolab { };
+
   audioop-lts =
     if pythonAtLeast "3.13" then callPackage ../development/python-modules/audioop-lts { } else null;
 
