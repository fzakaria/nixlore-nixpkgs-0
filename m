From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiopowerwall: init at 0.4.1
Date: Wed, 14 Oct 2026 02:57:26 +0000
Message-ID: <573855.patch.a9b6cd3e368f@nixpkgs.nixlore.dev>
In-Reply-To: <573855@nixpkgs.nixlore.dev>
References: <573855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573855/commits/a9b6cd3e368f54090f5babc8b681d73650f452a4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopowerwall/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiopowerwall/default.nix

diff --git a/pkgs/development/python-modules/aiopowerwall/default.nix b/pkgs/development/python-modules/aiopowerwall/default.nix
new file mode 100644
index 000000000000..7769c7cf8b3e
--- /dev/null
+++ b/pkgs/development/python-modules/aiopowerwall/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  cryptography,
+  protobuf,
+  tesla-protocol,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiopowerwall";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Teslemetry";
+    repo = "aiopowerwall";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I1TdmsMgCGzBMAnx+QUTHB4UmxunmYnf+VS11kPrc8o=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    cryptography
+    protobuf
+    tesla-protocol
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiopowerwall" ];
+
+  meta = {
+    description = "Async Tesla Powerwall 3 client over the TEDAPI v1r RSA-signed LAN protocol";
+    homepage = "https://github.com/Teslemetry/aiopowerwall";
+    changelog = "https://github.com/Teslemetry/aiopowerwall/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..fddce9cd9ba3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -476,6 +476,8 @@ self: super: with self; {
 
   aiopnsense = callPackage ../development/python-modules/aiopnsense { };
 
+  aiopowerwall = callPackage ../development/python-modules/aiopowerwall { };
+
   aioprocessing = callPackage ../development/python-modules/aioprocessing { };
 
   aioprometheus = callPackage ../development/python-modules/aioprometheus { };
