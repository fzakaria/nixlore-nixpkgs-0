From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.shopify-spy: init at 0.4.1
Date: Sat, 31 Oct 2026 22:16:37 +0000
Message-ID: <581562.patch.55e7eb4b7e09@nixpkgs.nixlore.dev>
In-Reply-To: <581562@nixpkgs.nixlore.dev>
References: <581562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581562/commits/55e7eb4b7e093fd18e5f37f96f364a8536d5d752
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/shopify-spy/default.nix    | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/shopify-spy/default.nix

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
new file mode 100644
index 000000000000..9cfbf8132dd8
--- /dev/null
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  defusedxml,
+  httpx,
+  platformdirs,
+  protego,
+  pydantic,
+  pyyaml,
+  rich,
+  typer,
+
+  # optional-dependencies
+  xlsxwriter,
+
+  # tests
+  openpyxl,
+  pytest-asyncio,
+  pytestCheckHook,
+  respx,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "shopify-spy";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ndgigliotti";
+    repo = "shopify-spy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oPcL7zni9vi9cPJgBvlT6I9Ve0KmlUJdCuHsdskmR5c=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    defusedxml
+    httpx
+    platformdirs
+    protego
+    pydantic
+    pyyaml
+    rich
+    typer
+  ];
+
+  optional-dependencies = {
+    excel = [ xlsxwriter ];
+  };
+
+  nativeCheckInputs = [
+    openpyxl
+    pytest-asyncio
+    pytestCheckHook
+    respx
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  disabledTestMarks = [
+    # Calls real stores
+    "integration"
+    # Runs the CLI against local servers with tight timeouts
+    "e2e"
+  ];
+
+  pythonImportsCheck = [ "shopify_spy" ];
+
+  meta = {
+    description = "Python library and CLI to scrape product data, images, and collections from Shopify and WooCommerce stores";
+    homepage = "https://github.com/ndgigliotti/shopify-spy";
+    changelog = "https://github.com/ndgigliotti/shopify-spy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ndgigliotti ];
+    mainProgram = "shopify-spy";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5485e4e79248..198c931ed883 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19251,6 +19251,8 @@ self: super: with self; {
 
   shodan = callPackage ../development/python-modules/shodan { };
 
+  shopify-spy = callPackage ../development/python-modules/shopify-spy { };
+
   shortuuid = callPackage ../development/python-modules/shortuuid { };
 
   should-dsl = callPackage ../development/python-modules/should-dsl { };
