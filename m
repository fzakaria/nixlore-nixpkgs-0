From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.cross-web: init at 0.4.1
Date: Sat, 14 Feb 2026 19:05:55 +0000
Message-ID: <490474.patch.9d25aa65d337@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/9d25aa65d337b0a548016ab4a2b962c996d3b587
X-GitHub-Login: mdaniels5757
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
index 9f8998f0b395..17af6faadd34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3266,6 +3266,8 @@ self: super: with self; {
 
   crontab = callPackage ../development/python-modules/crontab { };
 
+  cross-web = callPackage ../development/python-modules/cross-web { };
+
   crossandra = callPackage ../development/python-modules/crossandra { };
 
   crossplane = callPackage ../development/python-modules/crossplane { };
