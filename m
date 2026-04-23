From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python314Packages.audio-hotplug: init at 0.1.0
Date: Thu, 23 Apr 2026 01:18:56 +0000
Message-ID: <512613.patch.16dfcd3e0ffa@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613/commits/16dfcd3e0ffa89f8d7e41199e6bb22ab7f90a14b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/audio-hotplug/default.nix  | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/audio-hotplug/default.nix

diff --git a/pkgs/development/python-modules/audio-hotplug/default.nix b/pkgs/development/python-modules/audio-hotplug/default.nix
new file mode 100644
index 000000000000..efe5a48a3659
--- /dev/null
+++ b/pkgs/development/python-modules/audio-hotplug/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyobjc-framework-CoreAudio,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyudev,
+  stdenv,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "audio-hotplug";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LedFx";
+    repo = "audio-hotplug";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xq81AfJ5E8lAk1JohD7/RlEDVRrbi/ScX80nMiRd+dY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.13,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies =
+    lib.optionals stdenv.hostPlatform.isLinux [ pyudev ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin pyobjc-framework-CoreAudio;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "audio_hotplug" ];
+
+  meta = {
+    description = "Wrapper for Auburns' FastNoise Lite noise generation library";
+    homepage = "https://github.com/tizilogic/PyFastNoiseLite";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06b74847ddc9..adcfa285fd91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1224,6 +1224,8 @@ self: super: with self; {
 
   audible = callPackage ../development/python-modules/audible { };
 
+  audio-hotplug = callPackage ../development/python-modules/audio-hotplug { };
+
   audioop-lts =
     if pythonAtLeast "3.13" then callPackage ../development/python-modules/audioop-lts { } else null;
 
