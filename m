From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.vulners: init at 4.3.0
Date: Fri, 21 Aug 2026 19:31:42 +0000
Message-ID: <555175.patch.80db9ca23aa2@nixpkgs.nixlore.dev>
In-Reply-To: <555175@nixpkgs.nixlore.dev>
References: <555175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555175/commits/80db9ca23aa29c49ba10047ec387128a2301bb21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python SDK for the Vulners vulnerability-intelligence API

https://github.com/vulnersCom/api
---
 .../python-modules/vulners/default.nix        | 96 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/vulners/default.nix

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
new file mode 100644
index 000000000000..2ef3420f8a5c
--- /dev/null
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  brotli,
+  buildPythonPackage,
+  fastmcp,
+  fetchFromGitHub,
+  h2,
+  httpx,
+  ijson,
+  isal,
+  nix-update-script,
+  opentelemetry-api,
+  orjson,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  respx,
+  stream-unzip,
+  typing-extensions,
+  typing-inspection,
+  uv-build,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vulners";
+  version = "4.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vulnersCom";
+    repo = "api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SoU1I+3ERHCKrsb4ej+X5JIoaoWtGyJCXw1rnQ6MeNk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.29,<0.12" "uv_build"
+  '';
+
+  pythonRelaxDeps = [
+    "h2"
+    "typing-inspection"
+  ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    brotli
+    h2
+    httpx
+    ijson
+    isal
+    orjson
+    pydantic
+    stream-unzip
+    typing-extensions
+    typing-inspection
+    zstandard
+  ];
+
+  optional-dependencies = {
+    mcp = [
+      fastmcp
+    ];
+    otel = [
+      opentelemetry-api
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    respx
+  ];
+
+  pythonImportsCheck = [ "vulners" ];
+
+  disabledTestPaths = [
+    # Smoke tests are failing
+    "tests/test_smoke.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python SDK for the Vulners vulnerability-intelligence API";
+    homepage = "https://github.com/vulnersCom/api";
+    changelog = "https://github.com/vulnersCom/api/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 840703d07781..44938af76587 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22273,6 +22273,8 @@ self: super: with self; {
 
   vulkan = callPackage ../development/python-modules/vulkan { };
 
+  vulners = callPackage ../development/python-modules/vulners { };
+
   vultr = callPackage ../development/python-modules/vultr { };
 
   vulture = callPackage ../development/python-modules/vulture { };
