From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dragonfly: rename to dragonfly2
Date: Sat, 07 Nov 2026 18:20:38 +0000
Message-ID: <584623.patch.16b1eed94580@nixpkgs.nixlore.dev>
In-Reply-To: <584623@nixpkgs.nixlore.dev>
References: <584623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584623/commits/16b1eed9458046b620ee32c1f4c9f27b22cb2f00
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the normalized PyPI project name, which pythonRuntimeDepsCheck requires.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/dragonfly/default.nix      | 85 -------------------
 .../python-modules/dragonfly2/default.nix     | 85 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 87 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dragonfly/default.nix
 create mode 100644 pkgs/development/python-modules/dragonfly2/default.nix

diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
deleted file mode 100644
index ea48b805e07f..000000000000
--- a/pkgs/development/python-modules/dragonfly/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  decorator,
-  fetchFromGitHub,
-  json-rpc,
-  kaldi-active-grammar,
-  lark,
-  packaging,
-  psutil,
-  pynput,
-  pyperclip,
-  regex,
-  requests,
-  setuptools,
-  six,
-  sounddevice,
-  webrtcvad,
-  werkzeug,
-  wmctrl,
-  xdotool,
-  xprop,
-}:
-
-buildPythonPackage rec {
-  pname = "dragonfly";
-  version = "0.35.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dictation-toolbox";
-    repo = "dragonfly";
-    tag = version;
-    hash = "sha256-sqEEEr5/KG3cn4rmOGJt9zMNAjeLO6h3NJgg0EyewrM=";
-  };
-
-  postPatch = ''
-    substituteInPlace dragonfly/actions/keyboard/_x11_xdotool.py \
-      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
-    substituteInPlace dragonfly/windows/x11_window.py \
-      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
-      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xprop}/bin/xprop"' \
-      --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
-  '';
-
-  pythonRemoveDeps = [ "lark-parser" ];
-
-  propagatedBuildInputs = [
-    decorator
-    json-rpc
-    lark
-    packaging
-    psutil
-    pynput
-    pyperclip
-    regex
-    requests
-    setuptools # needs pkg_resources at runtime
-    six
-    werkzeug
-  ];
-
-  optional-dependencies = {
-    kaldi = [
-      kaldi-active-grammar
-      sounddevice
-      webrtcvad
-    ];
-  };
-
-  # Too many tests fail because of the unusual environment or
-  # because of the missing dependencies for some of the engines.
-  doCheck = false;
-
-  pythonImportsCheck = [ "dragonfly" ];
-
-  meta = {
-    description = "Speech recognition framework allowing powerful Python-based scripting";
-    homepage = "https://github.com/dictation-toolbox/dragonfly";
-    changelog = "https://github.com/dictation-toolbox/dragonfly/blob/${version}/CHANGELOG.rst";
-    license = lib.licenses.lgpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/dragonfly2/default.nix b/pkgs/development/python-modules/dragonfly2/default.nix
new file mode 100644
index 000000000000..f770ceee2808
--- /dev/null
+++ b/pkgs/development/python-modules/dragonfly2/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  decorator,
+  fetchFromGitHub,
+  json-rpc,
+  kaldi-active-grammar,
+  lark,
+  packaging,
+  psutil,
+  pynput,
+  pyperclip,
+  regex,
+  requests,
+  setuptools,
+  six,
+  sounddevice,
+  webrtcvad,
+  werkzeug,
+  wmctrl,
+  xdotool,
+  xprop,
+}:
+
+buildPythonPackage rec {
+  pname = "dragonfly2";
+  version = "0.35.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dictation-toolbox";
+    repo = "dragonfly";
+    tag = version;
+    hash = "sha256-sqEEEr5/KG3cn4rmOGJt9zMNAjeLO6h3NJgg0EyewrM=";
+  };
+
+  postPatch = ''
+    substituteInPlace dragonfly/actions/keyboard/_x11_xdotool.py \
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
+    substituteInPlace dragonfly/windows/x11_window.py \
+      --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
+      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xprop}/bin/xprop"' \
+      --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
+  '';
+
+  pythonRemoveDeps = [ "lark-parser" ];
+
+  propagatedBuildInputs = [
+    decorator
+    json-rpc
+    lark
+    packaging
+    psutil
+    pynput
+    pyperclip
+    regex
+    requests
+    setuptools # needs pkg_resources at runtime
+    six
+    werkzeug
+  ];
+
+  optional-dependencies = {
+    kaldi = [
+      kaldi-active-grammar
+      sounddevice
+      webrtcvad
+    ];
+  };
+
+  # Too many tests fail because of the unusual environment or
+  # because of the missing dependencies for some of the engines.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dragonfly" ];
+
+  meta = {
+    description = "Speech recognition framework allowing powerful Python-based scripting";
+    homepage = "https://github.com/dictation-toolbox/dragonfly";
+    changelog = "https://github.com/dictation-toolbox/dragonfly/blob/${version}/CHANGELOG.rst";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 66acc4e78ea8..e2c0f4f0a279 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -238,6 +238,7 @@ mapAliases {
   dns = throw "'dns' has been renamed to/replaced by 'dnspython'"; # Converted to throw 2025-10-29
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
+  dragonfly = dragonfly2; # Added 2026-11-07
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebb6b0ca8d29..a7302a9439f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5260,7 +5260,7 @@ self: super: with self; {
 
   draftjs-exporter = callPackage ../development/python-modules/draftjs-exporter { };
 
-  dragonfly = callPackage ../development/python-modules/dragonfly { };
+  dragonfly2 = callPackage ../development/python-modules/dragonfly2 { };
 
   dragonmapper = callPackage ../development/python-modules/dragonmapper { };
 
