From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slidge: init at 0.4.0
Date: Tue, 14 Jul 2026 17:27:44 +0000
Message-ID: <541886.patch.787cdcef7b66@nixpkgs.nixlore.dev>
In-Reply-To: <541886@nixpkgs.nixlore.dev>
References: <541886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541886/commits/787cdcef7b6657cc0fd4d342a65fb527b5226348
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slidge/default.nix         | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/slidge/default.nix

diff --git a/pkgs/development/python-modules/slidge/default.nix b/pkgs/development/python-modules/slidge/default.nix
new file mode 100644
index 000000000000..c00ad52c3ade
--- /dev/null
+++ b/pkgs/development/python-modules/slidge/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  aiohttp,
+  alembic,
+  configargparse,
+  defusedxml,
+  pillow,
+  python-magic,
+  qrcode,
+  slixmpp,
+  sqlalchemy,
+  thumbhash,
+
+  # check dependencies
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slidge";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "slidge";
+    repo = "slidge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VdK6GE3P9iZabR/qjaqkaq3VNRtDn0O7ty2NIHMOmBE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    alembic
+    configargparse
+    defusedxml
+    pillow
+    python-magic
+    qrcode
+    slixmpp
+    sqlalchemy
+    thumbhash
+  ];
+
+  pythonRelaxDeps = true;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  disabledTestPaths = [
+    # Using slixmpp.test.ComponentXMPP which was removed in latest slixmpp
+    "tests/test_adhoc/test_confirmation.py"
+    "tests/test_chat_commands.py"
+  ];
+
+  disabledTests = [
+    "test_vcard_temp"
+  ];
+
+  meta = {
+    changelog = "https://codeberg.org/slidge/slidge/releases/tag/${finalAttrs.src.tag}";
+    description = "Gateway Library for XMPP to Other Networks";
+    homepage = "https://slidge.im/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ haansn08 ];
+  };
+
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 610a2f84c30a..c1601b55a734 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18730,6 +18730,8 @@ self: super: with self; {
 
   slicerator = callPackage ../development/python-modules/slicerator { };
 
+  slidge = callPackage ../development/python-modules/slidge { };
+
   slip10 = callPackage ../development/python-modules/slip10 { };
 
   slither-analyzer = callPackage ../development/python-modules/slither-analyzer { };
