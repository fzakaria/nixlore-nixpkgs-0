From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-testclient: init at 0.4.1
Date: Fri, 22 May 2026 08:38:41 +0000
Message-ID: <522953.patch.4a3296d2e4bf@nixpkgs.nixlore.dev>
In-Reply-To: <522953@nixpkgs.nixlore.dev>
References: <522953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522953/commits/4a3296d2e4bff622b708151291d4011ca888b17a
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../starlette-testclient/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/starlette-testclient/default.nix

diff --git a/pkgs/development/python-modules/starlette-testclient/default.nix b/pkgs/development/python-modules/starlette-testclient/default.nix
new file mode 100644
index 000000000000..69fd8d9dc52e
--- /dev/null
+++ b/pkgs/development/python-modules/starlette-testclient/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  requests,
+  starlette,
+
+  # tests
+  anyio,
+  dirty-equals,
+  pytestCheckHook,
+  sniffio,
+  trio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "starlette-testclient";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "starlette_testclient";
+    inherit (finalAttrs) version;
+    hash = "sha256-npk//hL6tFYGEWJXgTmGYSJi/hXBu23J45zGhpOsH8U=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    starlette
+  ];
+
+  nativeCheckInputs = [
+    anyio
+    dirty-equals
+    pytestCheckHook
+    sniffio
+    trio
+  ];
+
+  pytestFlags = [
+    # ResourceWarnings from newer anyio fail the suite due to upstream
+    # filterwarnings = ["error"] in pyproject.toml
+    "-Wignore::ResourceWarning"
+  ];
+
+  pythonImportsCheck = [ "starlette_testclient" ];
+
+  meta = {
+    description = "Backport of Starlette TestClient using requests";
+    homepage = "https://github.com/Kludex/starlette-testclient";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tembleking ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ace6ceb4be9..cda50c79862a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19595,6 +19595,8 @@ self: super: with self; {
 
   starlette-context = callPackage ../development/python-modules/starlette-context { };
 
+  starlette-testclient = callPackage ../development/python-modules/starlette-testclient { };
+
   starlette-wtf = callPackage ../development/python-modules/starlette-wtf { };
 
   starline = callPackage ../development/python-modules/starline { };
