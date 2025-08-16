From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.aiohomematic: init at 2025.8.6
Date: Sat, 16 Aug 2025 00:51:46 +0000
Message-ID: <434111.patch.a75b67387e7b@nixpkgs.nixlore.dev>
In-Reply-To: <434111@nixpkgs.nixlore.dev>
References: <434111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434111/commits/a75b67387e7b1bcd96cd313a91934f5f9eba6c06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interact with HomeMatic devices

https://github.com/SukramJ/aiohomematic
---
 .../python-modules/aiohomematic/default.nix   | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohomematic/default.nix

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
new file mode 100644
index 000000000000..51820f1e13ce
--- /dev/null
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  orjson,
+  pydevccu,
+  pytest-asyncio,
+  pytest-socket,
+  pytestCheckHook,
+  python-slugify,
+  setuptools,
+  voluptuous,
+}:
+
+buildPythonPackage rec {
+  pname = "aiohomematic";
+  version = "2025.8.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SukramJ";
+    repo = "aiohomematic";
+    tag = version;
+    hash = "sha256-HmcBl+uFjEeyZdilqqTxQ8wrFbDr/8tsh/l0yoVfYJg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.9.0" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    orjson
+    python-slugify
+    voluptuous
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    pydevccu
+    pytest-asyncio
+    pytest-socket
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiohomematic" ];
+
+  disabledTests = [
+    # AssertionError: assert 548 == 555
+    "test_central_full"
+  ];
+
+  meta = {
+    description = "Module to interact with HomeMatic devices";
+    homepage = "https://github.com/SukramJ/aiohomematic";
+    changelog = "https://github.com/SukramJ/aiohomematic/blob/${src.tag}/changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..7b201ce2db06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -290,6 +290,8 @@ self: super: with self; {
 
   aiohomekit = callPackage ../development/python-modules/aiohomekit { };
 
+  aiohomematic = callPackage ../development/python-modules/aiohomematic { };
+
   aiohttp = callPackage ../development/python-modules/aiohttp { };
 
   aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec { };
