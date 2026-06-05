From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.buildgrid-metering-client: init at 0.0.4
Date: Fri, 05 Jun 2026 23:00:40 +0000
Message-ID: <528618.patch.74cdaebc2e78@nixpkgs.nixlore.dev>
In-Reply-To: <528618@nixpkgs.nixlore.dev>
References: <528618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618/commits/74cdaebc2e7890d3c2d9b05855d24e4c7dbea3b9
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildgrid-metering-client/default.nix     | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/buildgrid-metering-client/default.nix

diff --git a/pkgs/development/python-modules/buildgrid-metering-client/default.nix b/pkgs/development/python-modules/buildgrid-metering-client/default.nix
new file mode 100644
index 000000000000..922f8641af9a
--- /dev/null
+++ b/pkgs/development/python-modules/buildgrid-metering-client/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+
+  pydantic,
+  aiohttp,
+  async-lru,
+  tenacity,
+  cachetools,
+  requests,
+
+  httpx,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "buildgrid-metering-client";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-mA1nBIYZ8i/zaJzEe3ZVRcdxgy84HvmIczA0Tpsl06c=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    aiohttp
+    async-lru
+    tenacity
+    cachetools
+    requests
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "buildgrid_metering" ];
+
+  meta = {
+    description = "Client library of the BuildGrid metering service";
+    homepage = "https://gitlab.com/BuildGrid/buildgrid-metering-client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ shymega ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d0c7066b3ea..c51c8b816778 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2762,6 +2762,8 @@ self: super: with self; {
 
   buildcatrust = callPackage ../development/python-modules/buildcatrust { };
 
+  buildgrid-metering-client = callPackage ../development/python-modules/buildgrid-metering-client { };
+
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
   bumble = callPackage ../development/python-modules/bumble { };
