From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiovitesy: init at 1.4.0
Date: Wed, 14 Oct 2026 03:35:10 +0000
Message-ID: <573868.patch.2fa9a4b3d932@nixpkgs.nixlore.dev>
In-Reply-To: <573868@nixpkgs.nixlore.dev>
References: <573868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573868/commits/2fa9a4b3d9324a0868201c346b539e77312257fd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiovitesy/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiovitesy/default.nix

diff --git a/pkgs/development/python-modules/aiovitesy/default.nix b/pkgs/development/python-modules/aiovitesy/default.nix
new file mode 100644
index 000000000000..c6f1412e82c5
--- /dev/null
+++ b/pkgs/development/python-modules/aiovitesy/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiohttp,
+  aiomqtt,
+  buildPythonPackage,
+  fetchFromGitHub,
+  openssl,
+  orjson,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiovitesy";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chemelli74";
+    repo = "aiovitesy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dbTgwtv+jxaYFgwEYUij0uANFyQ+J+G85b54ZPrSr9Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    aiomqtt
+    orjson
+  ];
+
+  nativeCheckInputs = [
+    openssl
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiovitesy" ];
+
+  meta = {
+    description = "Python library to control Vitesy devices";
+    homepage = "https://github.com/chemelli74/aiovitesy";
+    changelog = "https://github.com/chemelli74/aiovitesy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..3ff9fef8a138 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -608,6 +608,8 @@ self: super: with self; {
 
   aiovban-pyaudio = callPackage ../development/python-modules/aiovban-pyaudio { };
 
+  aiovitesy = callPackage ../development/python-modules/aiovitesy { };
+
   aiovlc = callPackage ../development/python-modules/aiovlc { };
 
   aiovodafone = callPackage ../development/python-modules/aiovodafone { };
