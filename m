From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Sun, 07 Jun 2026 05:39:36 +0000
Message-ID: <529027.patch.7580ca4afd8c@nixpkgs.nixlore.dev>
In-Reply-To: <529027@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027/commits/7580ca4afd8c6db7647148682b1ab92e387a3d00
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot (Claude Opus 4.8)
---
 .../python-modules/aioptdevices/default.nix   | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioptdevices/default.nix

diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
new file mode 100644
index 000000000000..a26c8660525d
--- /dev/null
+++ b/pkgs/development/python-modules/aioptdevices/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  orjson,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioptdevices";
+  version = "2026.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ParemTech-Inc";
+    repo = "aioptdevices";
+    tag = "v2026.07.1";
+    hash = "sha256-6vF64lmPSU95YpkrqNh5jAWnoUHZqXn7WK9xtc4sKs8=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ", 'versioningit'" "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+
+    # test_connection.py imports secret.py at module level. It holds live API
+    # credentials and is gitignored upstream, so create a stub to allow collection
+    echo 'TOKEN = "token"' > tests/secret.py
+    echo 'DEVICE_ID = "device-id"' >> tests/secret.py
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    orjson
+  ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aioptdevices" ];
+
+  disabledTests = [
+    # require network access and live API credentials
+    "test_real_server"
+    "test_real_server_multi"
+  ];
+
+  meta = {
+    description = "Fetch PTDevices information from the PTDevices servers";
+    homepage = "https://github.com/ParemTech-Inc/aioptdevices";
+    changelog = "https://github.com/ParemTech-Inc/aioptdevices/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59611c41a313..31fdb1dbe5db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -474,6 +474,8 @@ self: super: with self; {
 
   aioprometheus = callPackage ../development/python-modules/aioprometheus { };
 
+  aioptdevices = callPackage ../development/python-modules/aioptdevices { };
+
   aiopulse = callPackage ../development/python-modules/aiopulse { };
 
   aiopulsegrow = callPackage ../development/python-modules/aiopulsegrow { };
