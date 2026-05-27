From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.httpcore2: init at 2.2.0
Date: Wed, 27 May 2026 13:17:49 +0000
Message-ID: <524838.patch.3b320b0e796a@nixpkgs.nixlore.dev>
In-Reply-To: <524838@nixpkgs.nixlore.dev>
References: <524838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524838/commits/3b320b0e796ab87d3743c85a3e80e31f2f7562f7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpcore2/default.nix      | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpcore2/default.nix

diff --git a/pkgs/development/python-modules/httpcore2/default.nix b/pkgs/development/python-modules/httpcore2/default.nix
new file mode 100644
index 000000000000..f7708b751017
--- /dev/null
+++ b/pkgs/development/python-modules/httpcore2/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  hatch-fancy-pypi-readme,
+  uv-dynamic-versioning,
+
+  # dependencies
+  certifi,
+  h11,
+
+  # optional dependencies
+  h2,
+  socksio,
+  trio,
+  anyio,
+
+  # tests
+  pytestCheckHook,
+  pytest-httpbin,
+  pytest-trio,
+
+  # reverse deps
+  httpx2,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "httpcore2";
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
+    pushd src/httpcore2
+  '';
+
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    certifi
+    h11
+  ];
+
+  optional-dependencies = {
+    asyncio = [ anyio ];
+    http2 = [ h2 ];
+    socks = [ socksio ];
+    trio = [ trio ];
+  };
+
+  pythonImportsCheck = [
+    "httpcore2"
+  ];
+
+  preCheck = ''
+    popd
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-httpbin
+    pytest-trio
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pytestFlags = [ "tests/httpcore2" ];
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
+    changelog = "https://github.com/pydantic/httpx2/blob/${finalAttrs.src.tag}/src/httpcore2/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ed1ce5b08d2..4dcc253b0909 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7299,6 +7299,8 @@ self: super: with self; {
 
   httpcore = callPackage ../development/python-modules/httpcore { };
 
+  httpcore2 = callPackage ../development/python-modules/httpcore2 { };
+
   httpie = callPackage ../development/python-modules/httpie { };
 
   httpie-ntlm = callPackage ../development/python-modules/httpie-ntlm { };
