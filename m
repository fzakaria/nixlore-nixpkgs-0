From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.e2b: 1.5.1 -> 2.39.1
Date: Wed, 02 Sep 2026 23:15:46 +0000
Message-ID: <559318.patch.0cc4a2ec696d@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/0cc4a2ec696d6b7d533f1d1b4a837d2da9ee66ec
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/e2b-dev/E2B/releases

The 2.x transport stack replaced httpcore and google's protobuf with pyqwest,
protobuf-py and connectrpc, and the build backend moved from poetry-core to
uv-build.

Run the offline half of upstream's test suite: everything under
tests/{async,sync,bugs} drives a real sandbox and needs an API key, but the
256 tests matching tests/test_*.py exercise the new transport stack against an
in-process envd frame server. That server binds a local socket, hence
__darwinAllowLocalNetworking.

Also correct meta.license -- the SDK sources and PyPI metadata are MIT, only
the monorepo root is Apache-2.0 -- reword meta.description, which started with
the package name, and add meta.changelog.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../python-modules/e2b/default.nix            | 75 +++++++++++++------
 1 file changed, 54 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index b69af4f5ca00..35a55f926f4e 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -4,60 +4,93 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  uv-build,
 
   # dependencies
   attrs,
-  httpcore,
+  connectrpc,
+  dockerfile-parse,
+  h2,
   httpx,
   packaging,
-  protobuf,
+  protobuf-py,
+  pyqwest,
   python-dateutil,
+  rich,
   typing-extensions,
+  wcmatch,
+
+  # tests
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "1.5.1";
+  version = "2.39.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "E2B";
-    tag = "@e2b/python-sdk@${version}";
-    hash = "sha256-6THRc4rv/mzOWbsN1FpUu56kjvHvVBssK2glNoGdSzI=";
+    tag = "@e2b/python-sdk@${finalAttrs.version}";
+    hash = "sha256-bB5MGXd3W66/hjodSqTAmlnr6iJjGx/5ET6nOofdkrI=";
   };
 
-  sourceRoot = "${src.name}/packages/python-sdk";
+  sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
 
-  build-system = [
-    poetry-core
-  ];
+  # Upstream caps the build backend at uv_build<0.11.0; ours is newer.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.0,<0.11.0" "uv_build"
+  '';
 
-  pythonRelaxDeps = [
-    "protobuf"
+  build-system = [
+    uv-build
   ];
 
   dependencies = [
     attrs
-    httpcore
+    connectrpc
+    dockerfile-parse
+    h2
     httpx
     packaging
-    protobuf
+    protobuf-py
+    pyqwest
     python-dateutil
+    rich
     typing-extensions
+    wcmatch
   ];
 
   pythonImportsCheck = [ "e2b" ];
 
-  # Tests require an API key
-  # e2b.exceptions.AuthenticationException: API key is required, please visit the Team tab at https://e2b.dev/dashboard to get your API key.
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  # Everything under tests/{async,sync,bugs} drives a real sandbox and needs an
+  # API key. The rest runs offline against an in-process envd frame server.
+  enabledTestPaths = [ "tests/test_*.py" ];
+
+  # Import e2b from $out rather than the source tree.
+  preCheck = ''
+    rm -r e2b
+  '';
+
+  # The offline tests exercise the transport against an in-process server.
+  __darwinAllowLocalNetworking = true;
 
   meta = {
-    description = "E2B SDK that give agents cloud environments";
+    description = "Cloud environments for AI agents";
     homepage = "https://github.com/e2b-dev/E2B/blob/main/packages/python-sdk";
-    license = lib.licenses.asl20;
+    changelog = "https://github.com/e2b-dev/E2B/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
