From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.pyzotero: init at 1.11.0
Date: Sun, 05 Apr 2026 16:59:11 +0000
Message-ID: <506999.patch.041596c64a57@nixpkgs.nixlore.dev>
In-Reply-To: <506999@nixpkgs.nixlore.dev>
References: <506999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506999/commits/041596c64a57ba6658ab2a3ec57ae2a0c7291a9c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub: https://github.com/urschrei/pyzotero
Homepage: https://pyzotero.readthedocs.io/en/latest/

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyzotero/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzotero/default.nix

diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix
new file mode 100644
index 000000000000..939c59bc1c24
--- /dev/null
+++ b/pkgs/development/python-modules/pyzotero/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  bibtexparser,
+  feedparser,
+  httpx,
+  whenever,
+  pytest-asyncio,
+
+  # tests
+  pytest-cov-stub,
+  pytestCheckHook,
+  python-dateutil,
+  pytz,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyzotero";
+  version = "1.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "urschrei";
+    repo = "pyzotero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8K9Lg9Ehl0QARU2tAidMyynorPIMGtxDXzshmbpb6So=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv-build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    bibtexparser
+    feedparser
+    httpx
+    whenever
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    python-dateutil
+    pytz
+  ];
+
+  pythonImportsCheck = [ "pyzotero" ];
+
+  meta = {
+    description = "Python client for the Zotero API";
+    homepage = "https://pyzotero.readthedocs.io/en/latest/";
+    downloadPage = "https://pyzotero.readthedocs.io/en/latest/";
+    changelog = "https://github.com/urschrei/pyzotero/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.blueOak100;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd93bc07c70d..8d3eec0850b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16305,6 +16305,8 @@ self: super: with self; {
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
 
+  pyzotero = callPackage ../development/python-modules/pyzotero { };
+
   pyzstd = callPackage ../development/python-modules/pyzstd { zstd-c = pkgs.zstd; };
 
   pyzx = callPackage ../development/python-modules/pyzx { };
