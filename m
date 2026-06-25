From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.pocketbase: init at 0.17.3
Date: Thu, 25 Jun 2026 11:24:32 +0000
Message-ID: <535249.patch.bd0c3aeef5b6@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/bd0c3aeef5b6f24c31bbfe80739effb0e4711629
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pocketbase/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/pocketbase/default.nix

diff --git a/pkgs/development/python-modules/pocketbase/default.nix b/pkgs/development/python-modules/pocketbase/default.nix
new file mode 100644
index 000000000000..11835bb4cc53
--- /dev/null
+++ b/pkgs/development/python-modules/pocketbase/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  uv-build,
+  # Dependencies
+  httpx,
+  # Tests
+  pytestCheckHook,
+  pytest-httpx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pocketbase";
+  version = "0.17.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vaphes";
+    repo = "pocketbase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lHy2CPJ8LBtnVf3WSqZvKQZHdSuYVffiSLoNBN97sEE=";
+  };
+
+  postPatch = ''
+    # Remove uv_build version requirement
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.8,<0.12.0" "uv_build"
+  '';
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-httpx
+  ];
+  pythonImportsCheck = [
+    "pocketbase"
+  ];
+  enabledTestPaths = [
+    "tests/"
+  ];
+  disabledTestPaths = [
+    # Tests under tests/integration requires additional dependencies.
+    "tests/integration"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "PocketBase client SDK for python";
+    homepage = "https://github.com/vaphes/pocketbase";
+    changelog = "https://github.com/vaphes/pocketbase/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4e25af01175..f176b25835f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13937,6 +13937,8 @@ self: super: with self; {
 
   pocket-tts = callPackage ../development/python-modules/pocket-tts { };
 
+  pocketbase = callPackage ../development/python-modules/pocketbase { };
+
   pocketsphinx = callPackage ../development/python-modules/pocketsphinx {
     inherit (pkgs) pocketsphinx;
   };
