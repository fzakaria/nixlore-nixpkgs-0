From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] python3Packages.httpx2-pytest: init at 2.0.0
Date: Thu, 17 Sep 2026 21:42:08 +0000
Message-ID: <564353.patch.66cfabc46d23@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/66cfabc46d2349292ff88a0fc05f663a5e874e21
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx2-pytest/default.nix  | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx2-pytest/default.nix

diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
new file mode 100644
index 000000000000..111f093e6be8
--- /dev/null
+++ b/pkgs/development/python-modules/httpx2-pytest/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  httpx2,
+  pytest,
+
+  # check inputs
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+}:
+
+# CAUTION: There is also a `pytest-httpx2` repo that exposes a different API.
+buildPythonPackage (finalAttrs: {
+  pname = "httpx2-pytest";
+  version = "2.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "angryfoxx";
+    repo = "httpx2-pytest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EWoigrWtUVTBePEDAeJjeWnD+afEGs0wdSSY1RW5Q1w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    httpx2
+    pytest
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "pytest_httpx2"
+  ];
+
+  meta = {
+    description = "Pytest-httpx fork for httpx2";
+    homepage = "https://github.com/angryfoxx/httpx2-pytest";
+    changelog = "https://github.com/angryfoxx/httpx2-pytest/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b52530cc7c1..f2ed8baee6e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7897,6 +7897,8 @@ self: super: with self; {
 
   httpx2 = callPackage ../development/python-modules/httpx2 { };
 
+  httpx2-pytest = callPackage ../development/python-modules/httpx2-pytest { };
+
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
   inherit (callPackage ../development/python-modules/huaweicloudsdk { })
