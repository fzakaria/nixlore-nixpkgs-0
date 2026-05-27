From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.httpx2: init at 2.2.0
Date: Wed, 27 May 2026 13:17:50 +0000
Message-ID: <524838.patch.4f9d6630536e@nixpkgs.nixlore.dev>
In-Reply-To: <524838@nixpkgs.nixlore.dev>
References: <524838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524838/commits/4f9d6630536e4c6111ede8dff133fe771c4365a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx2/default.nix         | 122 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx2/default.nix

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
new file mode 100644
index 000000000000..82f5a2acd0fd
--- /dev/null
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  isPyPy,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+  hatch-fancy-pypi-readme,
+  uv-dynamic-versioning,
+
+  # dependencies
+  anyio,
+  certifi,
+  httpcore2,
+  idna,
+
+  # optional dependencies
+  brotli,
+  brotlicffi,
+  click,
+  h2,
+  pygments,
+  rich,
+  socksio,
+  zstandard,
+
+  # tests
+  chardet,
+  pytestCheckHook,
+  pytest-httpbin,
+  pytest-trio,
+  trustme,
+  uvicorn,
+
+  # reverse deps
+  httpx2,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "httpx2";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "httpx2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RdoMDF5XVOkb4JCmytdF0JmBfTUcHuM1N+SD8r+RNiU=";
+  };
+
+  postPatch = ''
+    pushd src/httpx2
+  '';
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    anyio
+    certifi
+    httpcore2
+    idna
+  ];
+
+  optional-dependencies = {
+    brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
+    cli = [
+      click
+      pygments
+      rich
+    ];
+    http2 = [ h2 ];
+    socks = [ socksio ];
+    zstd = lib.optionals (pythonOlder "3.14") [ zstandard ];
+  };
+
+  pythonImportsCheck = [
+    "httpx2"
+  ];
+
+  preCheck = ''
+    popd
+  '';
+
+  nativeCheckInputs = [
+    chardet
+    pytestCheckHook
+    # pytest-httpbin
+    pytest-trio
+    trustme
+    uvicorn
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pytestFlags = [ "tests/httpx2" ];
+
+  disabledTests = [
+    # network access
+    "test_async_proxy_close"
+    "test_sync_proxy_close"
+  ];
+
+  passthru.tests = {
+    inherit httpx2;
+  };
+
+  __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A next generation HTTP client for Python";
+    homepage = "https://github.com/pydantic/httpx2";
+    changelog = "https://github.com/pydantic/httpx2/blob/${finalAttrs.src.tag}/src/httpx2/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4dcc253b0909..a18a31464372 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7335,6 +7335,8 @@ self: super: with self; {
 
   httpx-ws = callPackage ../development/python-modules/httpx-ws { };
 
+  httpx2 = callPackage ../development/python-modules/httpx2 { };
+
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
   hueble = callPackage ../development/python-modules/hueble { };
