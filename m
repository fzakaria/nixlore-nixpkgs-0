From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.volvocarsapi: init at 0.4.1
Date: Sun, 10 Aug 2025 02:36:06 +0000
Message-ID: <432415.patch.8dcdc21a24da@nixpkgs.nixlore.dev>
In-Reply-To: <432415@nixpkgs.nixlore.dev>
References: <432415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432415/commits/8dcdc21a24daffa78779b333cdb4b148bec026c1
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/volvocarsapi/default.nix   | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/volvocarsapi/default.nix

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
new file mode 100644
index 000000000000..7d0dfc1fbb37
--- /dev/null
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  aiohttp,
+  yarl,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "volvocarsapi";
+  version = "0.4.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "thomasddn";
+    repo = "volvo-cars-api";
+    tag = "v${version}";
+    hash = "sha256-YMrhVxDm8Cp8vbMVtdq6yoaAu8nUB7L2YG+LSkvMdZs=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "volvocarsapi"
+  ];
+
+  meta = {
+    description = "Python client for the Volvo Cars API";
+    homepage = "https://github.com/thomasddn/volvo-cars-api";
+    changelog = "https://github.com/thomasddn/volvo-cars-api/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 009c0093e8fa..db975fc06e73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19444,6 +19444,8 @@ self: super: with self; {
 
   voluptuous-stubs = callPackage ../development/python-modules/voluptuous-stubs { };
 
+  volvocarsapi = callPackage ../development/python-modules/volvocarsapi { };
+
   volvooncall = callPackage ../development/python-modules/volvooncall { };
 
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
