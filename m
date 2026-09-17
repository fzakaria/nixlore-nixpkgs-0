From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywiim: init at 2.3.7
Date: Thu, 17 Sep 2026 21:39:05 +0000
Message-ID: <564352.patch.db2aaacc4f58@nixpkgs.nixlore.dev>
In-Reply-To: <564352@nixpkgs.nixlore.dev>
References: <564352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564352/commits/db2aaacc4f58c52c6026ccf3e2f13e8b390e0785
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library for WiiM/LinkPlay device communication.

https://github.com/mjcumming/pywiim

Assisted-by: Claude Code (Sonnet 5)
---
 .../python-modules/pywiim/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywiim/default.nix

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
new file mode 100644
index 000000000000..e683cb8100af
--- /dev/null
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pydantic,
+  async-upnp-client,
+  m3u8,
+  mutagen,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "pywiim";
+  version = "2.3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mjcumming";
+    repo = "pywiim";
+    tag = "v${version}";
+    hash = "sha256-ORAC/94C8Q/ASr8qZmRQg2tlc46G4nLJg9+EHgJwGQ0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    async-upnp-client
+    m3u8
+    mutagen
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    pyyaml
+  ];
+
+  enabledTestPaths = [ "tests/unit" ];
+
+  pythonImportsCheck = [ "pywiim" ];
+
+  meta = {
+    description = "Python library for WiiM/LinkPlay device communication";
+    homepage = "https://github.com/mjcumming/pywiim";
+    changelog = "https://github.com/mjcumming/pywiim/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ linuxissuper ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38c9e74c71e9..87074ef4d4a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17518,6 +17518,8 @@ self: super: with self; {
     protobuf = protobuf6;
   };
 
+  pywiim = callPackage ../development/python-modules/pywiim { };
+
   pywikibot = callPackage ../development/python-modules/pywikibot { };
 
   pywilight = callPackage ../development/python-modules/pywilight { };
