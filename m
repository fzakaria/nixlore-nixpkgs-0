From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dettato: init at 2.0.0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 12:43:13 +0000
Message-ID: <591270.patch.5ac4f2f124ea@nixpkgs.nixlore.dev>
In-Reply-To: <591270@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270/commits/5ac4f2f124eaa6ab00488b669b785b670b3ed1f0
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dettato/default.nix        | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/dettato/default.nix

diff --git a/pkgs/development/python-modules/dettato/default.nix b/pkgs/development/python-modules/dettato/default.nix
new file mode 100644
index 000000000000..07daf8876faa
--- /dev/null
+++ b/pkgs/development/python-modules/dettato/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  torch,
+  numpy,
+  scipy,
+  soundfile,
+  soxr,
+  pretty-midi,
+  huggingface-hub,
+  safetensors,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dettato";
+  version = "2.0.0-unstable-2026-11-20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kobimusic";
+    repo = "dettato";
+    rev = "9b724251794f2bbd5eaa43e54734e5a251829130";
+    hash = "sha256-r11uQaEN9VJmqCZX2+cK9KsWAjHdS/UxHevceKWn7CE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    torch
+    numpy
+    scipy
+    soundfile
+    soxr
+    pretty-midi
+    huggingface-hub
+    safetensors
+  ];
+
+  meta = {
+    description = "Multi-instrument audio-to-MIDI transcriber";
+    homepage = "https://github.com/kobimusic/dettato";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ astro ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8da3de49a22c..c31f78794a3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4412,6 +4412,8 @@ self: super: with self; {
 
   detect-secrets = callPackage ../development/python-modules/detect-secrets { };
 
+  dettato = callPackage ../development/python-modules/dettato { };
+
   developer-disk-image = callPackage ../development/python-modules/developer-disk-image { };
 
   devgoldyutils = callPackage ../development/python-modules/devgoldyutils { };
