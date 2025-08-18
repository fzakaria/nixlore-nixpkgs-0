From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.edge-tts: init at 7.2.0
Date: Mon, 18 Aug 2025 12:33:05 +0000
Message-ID: <434720.patch.00e20aa15f81@nixpkgs.nixlore.dev>
In-Reply-To: <434720@nixpkgs.nixlore.dev>
References: <434720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434720/commits/00e20aa15f815e8f3ea97196afcd01f8e92fd50e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/edge-tts/default.nix       | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/edge-tts/default.nix

diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
new file mode 100644
index 000000000000..faca6600bbb2
--- /dev/null
+++ b/pkgs/development/python-modules/edge-tts/default.nix
@@ -0,0 +1,52 @@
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
+}:
+
+buildPythonPackage rec {
+  pname = "edge-tts";
+  version = "7.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rany2";
+    repo = "edge-tts";
+    tag = version;
+    hash = "sha256-HnMMh3N9mUF8ALRpgx1wjrF2RL2ntRyVOOz4RcJyRMI=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    certifi
+    tabulate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "edge_tts" ];
+
+  meta = {
+    description = "Microsoft Edge text-to-speech service WITHOUT Edge, Windows or API keys";
+    longDescription = ''
+      `edge-tts` is a Python module that allows you to use Microsoft
+      Edge's online text-to-speech service from within your Python
+      code or using the provided `edge-tts` or `edge-playback`
+      command.
+    '';
+    homepage = "https://github.com/rany2/edge-tts";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "edge-tts";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e20d69b6d51..8877aab790d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4549,6 +4549,8 @@ self: super: with self; {
 
   edalize = callPackage ../development/python-modules/edalize { };
 
+  edge-tts = callPackage ../development/python-modules/edge-tts { };
+
   editables = callPackage ../development/python-modules/editables { };
 
   editdistance = callPackage ../development/python-modules/editdistance { };
