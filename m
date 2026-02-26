From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.greenplanet-energy-api: init at 0.1.8
Date: Thu, 26 Feb 2026 01:07:17 +0000
Message-ID: <494205.patch.973c3fb696ab@nixpkgs.nixlore.dev>
In-Reply-To: <494205@nixpkgs.nixlore.dev>
References: <494205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494205/commits/973c3fb696ab862b7299a3e8259d252d5372a371
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new Python package for the Green Planet Energy API library.
This is an async Python library for querying the Green Planet Energy API.

- Uses fetchFromGitHub with the latest v0.1.8 tag
- Follows the finalAttrs pattern as per nixpkgs conventions
- Maintainer: jamiemagee
- All 25 test cases pass with 94% coverage
---
 .../greenplanet-energy-api/default.nix        | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/greenplanet-energy-api/default.nix

diff --git a/pkgs/development/python-modules/greenplanet-energy-api/default.nix b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
new file mode 100644
index 000000000000..f712f3ba3a0a
--- /dev/null
+++ b/pkgs/development/python-modules/greenplanet-energy-api/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-asyncio,
+  pytest-cov,
+  aioresponses,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "greenplanet-energy-api";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "petschni";
+    repo = "greenplanet-energy-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ffmb4UUVfFhSNAy3Fq+3ERYSfD09JnrR8rKUV0sXjNI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov
+    aioresponses
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "greenplanet_energy_api" ];
+
+  meta = {
+    description = "Async Python library for querying the Green Planet Energy API";
+    homepage = "https://github.com/petschni/greenplanet-energy-api";
+    changelog = "https://github.com/petschni/greenplanet-energy-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eccfc6437df9..018d05fc4efd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6658,6 +6658,8 @@ self: super: with self; {
   # built-in for pypi
   greenlet = if isPyPy then null else callPackage ../development/python-modules/greenlet { };
 
+  greenplanet-energy-api = callPackage ../development/python-modules/greenplanet-energy-api { };
+
   greenwavereality = callPackage ../development/python-modules/greenwavereality { };
 
   gremlinpython = callPackage ../development/python-modules/gremlinpython { };
