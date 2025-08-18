From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.edge-tts: init at 7.2.3
Date: Mon, 18 Aug 2025 12:44:57 +0000
Message-ID: <434726.patch.bb2404ae7f4d@nixpkgs.nixlore.dev>
In-Reply-To: <434726@nixpkgs.nixlore.dev>
References: <434726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434726/commits/bb2404ae7f4d1a8d89afe2890b91ffa10aa22be5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/edge-tts/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/edge-tts/default.nix

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
new file mode 100644
index 000000000000..f6f3c8c23f2a
--- /dev/null
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  aiohttp,
+  certifi,
+  tabulate,
+  typing-extensions,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "edge-tts";
+  version = "7.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rany2";
+    repo = "edge-tts";
+    tag = version;
+    hash = "sha256-JnwfvSa60oEbSEyD6q88Ey6IyGOwVWO0T75VrUKZmos=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    aiohttp
+    certifi
+    tabulate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "edge_tts" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Microsoft Edge text-to-speech service WITHOUT Edge, Windows and API keys";
+    longDescription = ''
+      `edge-tts` is a Python module that allows you to use Microsoft
+      Edge's online text-to-speech service from within your Python
+      code or using the provided `edge-tts` or `edge-playback`
+      command.
+    '';
+    homepage = "https://github.com/rany2/edge-tts";
+    license = with lib.licenses; [
+      mit # `src/edge_tts/srt_composer.py` only
+      lgpl3Plus # All remaining files
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "edge-tts";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bde77dda5bc1..4180e33482a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4673,6 +4673,8 @@ self: super: with self; {
 
   edalize = callPackage ../development/python-modules/edalize { };
 
+  edge-tts = callPackage ../development/python-modules/edge-tts { };
+
   editables = callPackage ../development/python-modules/editables { };
 
   editdistance = callPackage ../development/python-modules/editdistance { };
