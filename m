From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.cross-web: init at 0.4.1
Date: Wed, 21 Jan 2026 17:42:08 +0000
Message-ID: <482364.patch.562c0d3ea991@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/562c0d3ea991274451770d6ba4f6176d6aa9fdfc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for strawberry-graphql.
---
 .../python-modules/cross-web/default.nix      | 89 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/cross-web/default.nix

diff --git a/pkgs/development/python-modules/cross-web/default.nix b/pkgs/development/python-modules/cross-web/default.nix
new file mode 100644
index 000000000000..738faa760522
--- /dev/null
+++ b/pkgs/development/python-modules/cross-web/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  typing-extensions,
+
+  # optional-dependencies
+  fastapi,
+  httpx,
+  python-multipart,
+  starlette,
+  django,
+  flask,
+  werkzeug,
+  sanic,
+  aiohttp,
+  yarl,
+  quart,
+  chalice,
+  litestar,
+  sanic-testing,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cross-web";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "usecross";
+    repo = "cross-web";
+    rev = finalAttrs.version;
+    hash = "sha256-CH7SKePJcBgLPrdb3/qoim0Wzdx78+rNpJFWDHO7JWA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    integrations = [
+      fastapi
+      httpx
+      python-multipart
+      starlette
+      django
+      flask
+      werkzeug
+      sanic
+      aiohttp
+      yarl
+      quart
+      chalice
+      litestar
+      sanic-testing
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [
+    "cross_web"
+  ];
+
+  meta = {
+    description = "Universal web framework adapter for Python";
+    homepage = "https://github.com/usecross/cross-web";
+    changelog = "https://github.com/usecross/cross-web/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e36e27c656f..cd8310f85433 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3268,6 +3268,8 @@ self: super: with self; {
 
   crontab = callPackage ../development/python-modules/crontab { };
 
+  cross-web = callPackage ../development/python-modules/cross-web { };
+
   crossandra = callPackage ../development/python-modules/crossandra { };
 
   crossplane = callPackage ../development/python-modules/crossplane { };
