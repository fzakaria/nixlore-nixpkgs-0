From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fish-audio-sdk: init at 1.2.0
Date: Sat, 21 Feb 2026 07:51:06 +0000
Message-ID: <492690.patch.fe2814d29e34@nixpkgs.nixlore.dev>
In-Reply-To: <492690@nixpkgs.nixlore.dev>
References: <492690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492690/commits/fe2814d29e34b74262bd3b22c3fd384324e2ef0a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fish-audio-sdk/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/fish-audio-sdk/default.nix

diff --git a/pkgs/development/python-modules/fish-audio-sdk/default.nix b/pkgs/development/python-modules/fish-audio-sdk/default.nix
new file mode 100644
index 000000000000..dc0f2e355d53
--- /dev/null
+++ b/pkgs/development/python-modules/fish-audio-sdk/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  httpx-ws,
+  ormsgpack,
+  pydantic,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fish-audio-sdk";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fishaudio";
+    repo = "fish-audio-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ht3lVuJE1wv+Ky/q5quhO8C4mkw6EO4LkO/wSevRUhg=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    httpx
+    httpx-ws
+    ormsgpack
+    pydantic
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  # tests require network access and a valid API key
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "fishaudio"
+    "fish_audio_sdk"
+  ];
+
+  meta = {
+    description = "Official Python library for the Fish Audio API";
+    homepage = "https://github.com/fishaudio/fish-audio-python";
+    changelog = "https://github.com/fishaudio/fish-audio-python/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02c47a319fb8..0289aea084eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5492,6 +5492,8 @@ self: super: with self; {
 
   fiscalyear = callPackage ../development/python-modules/fiscalyear { };
 
+  fish-audio-sdk = callPackage ../development/python-modules/fish-audio-sdk { };
+
   fissix = callPackage ../development/python-modules/fissix { };
 
   fitbit = callPackage ../development/python-modules/fitbit { };
