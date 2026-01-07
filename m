From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/57] python3Packages.bumble: init at 0.0.221
Date: Wed, 07 Jan 2026 18:10:04 +0000
Message-ID: <477824.patch.3c325972ac35@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/3c325972ac35007af95e53f9181ca40b39f4f0a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bumble/default.nix         | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/bumble/default.nix

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
new file mode 100644
index 000000000000..005f6317713f
--- /dev/null
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -0,0 +1,93 @@
+{
+  aiohttp,
+  appdirs,
+  buildPythonPackage,
+  click,
+  cryptography,
+  fetchFromGitHub,
+  grpcio,
+  humanize,
+  lib,
+  libusb-package,
+  libusb1,
+  platformdirs,
+  prettytable,
+  prompt-toolkit,
+  protobuf,
+  pyee,
+  pyserial,
+  pyserial-asyncio,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyusb,
+  setuptools,
+  setuptools-scm,
+  tomli,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "bumble";
+  version = "0.0.221";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "bumble";
+    tag = "v${version}";
+    hash = "sha256-GCcvbYLHChvrsQuhFjeYnncjrzFqOlmL+LlG7t2iAkE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "libusb-package"
+  ];
+
+  dependencies = [
+    aiohttp
+    appdirs
+    click
+    cryptography
+    grpcio
+    humanize
+    libusb-package
+    libusb1
+    platformdirs
+    prettytable
+    prompt-toolkit
+    protobuf
+    pyee
+    pyserial
+    pyserial-asyncio
+    pyusb
+    tomli
+    websockets
+  ];
+
+  pythonImportsCheck = [ "bumble" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlags = [ "--asyncio-mode=auto" ];
+
+  disabledTests = [
+    # tests require networking
+    "test_android_netsim_connection"
+    "test_open_transport_with_metadata"
+  ];
+
+  meta = {
+    changelog = "https://github.com/google/bumble/releases/tag/${src.tag}";
+    description = "Bluetooth Stack for Apps, Emulation, Test and Experimentation";
+    homepage = "https://github.com/google/bumble";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad35132d2799..14db6d1d9a1b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2317,6 +2317,8 @@ self: super: with self; {
 
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
+  bumble = callPackage ../development/python-modules/bumble { };
+
   bump-my-version = callPackage ../development/python-modules/bump-my-version { };
 
   bump2version = callPackage ../development/python-modules/bump2version { };
