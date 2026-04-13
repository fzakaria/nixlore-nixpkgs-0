From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.sendspin: init at 5.9.0
Date: Mon, 13 Apr 2026 00:27:04 +0000
Message-ID: <509421.patch.62c34ba0eba0@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/62c34ba0eba0ad8dc8c9aa70dede792fb8e1df3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synchronized audio player for Sendspin servers

https://github.com/Sendspin/sendspin-cli
---
 .../python-modules/sendspin/default.nix       | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/sendspin/default.nix

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
new file mode 100644
index 000000000000..67e7bf4a0e44
--- /dev/null
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  aiosendspin-mpris,
+  aiosendspin,
+  av,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  pulsectl-asyncio,
+  pychromecast,
+  pytestCheckHook,
+  qrcode,
+  readchar,
+  rich,
+  setuptools,
+  sounddevice,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sendspin";
+  version = "5.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Sendspin";
+    repo = "sendspin-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-g+qw3mDHij50CEDKGjltMGNZoI6/HeJQ8zq8NSvD3Ls=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiosendspin
+    aiosendspin-mpris
+    av
+    numpy
+    pulsectl-asyncio
+    qrcode
+    readchar
+    rich
+    sounddevice
+  ];
+
+  optional-dependencies = {
+    cast = [ pychromecast ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sendspin" ];
+
+  disabledTests = [
+    #  AssertionError: assert None == (1, 'Digital')
+    "test_alsa_available_for_hw_device_with_mixer"
+    "test_hifiberry_dac_discovery"
+  ];
+
+  meta = {
+    description = "Synchronized audio player for Sendspin servers";
+    homepage = "https://github.com/Sendspin/sendspin-cli";
+    changelog = "https://github.com/Sendspin/sendspin-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 636462beadb6..ed446356596b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17493,6 +17493,8 @@ self: super: with self; {
 
   sendgrid = callPackage ../development/python-modules/sendgrid { };
 
+  sendspin = callPackage ../development/python-modules/sendspin { };
+
   senf = callPackage ../development/python-modules/senf { };
 
   sensai-utils = callPackage ../development/python-modules/sensai-utils { };
