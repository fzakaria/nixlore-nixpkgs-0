From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nsw-fuel-api-client: init at 1.1.3
Date: Sun, 27 Jul 2025 20:42:09 +0000
Message-ID: <428927.patch.c31f1605ab69@nixpkgs.nixlore.dev>
In-Reply-To: <428927@nixpkgs.nixlore.dev>
References: <428927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428927/commits/c31f1605ab69167bf46cc6ef1face8d116ad6c3e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nsw-fuel-api-client/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/nsw-fuel-api-client/default.nix

diff --git a/pkgs/development/python-modules/nsw-fuel-api-client/default.nix b/pkgs/development/python-modules/nsw-fuel-api-client/default.nix
new file mode 100644
index 000000000000..fc03069077b0
--- /dev/null
+++ b/pkgs/development/python-modules/nsw-fuel-api-client/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "nsw-fuel-api-client";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nickw444";
+    repo = "nsw-fuel-api-client";
+    tag = version;
+    hash = "sha256-3nkBDLmFOfYLvG5fi2subA9zxb51c7zWlhT4GaCQo9I=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [
+    "nsw_fuel"
+  ];
+
+  pytestFlags = [
+    "nsw_fuel_tests/unit.py"
+  ];
+
+  meta = {
+    description = "API Client for NSW Government Fuel Check application";
+    homepage = "https://github.com/nickw444/nsw-fuel-api-client";
+    changelog = "https://github.com/nickw444/nsw-fuel-api-client/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c85cb1d2f56b..8f4ada1c182a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10484,6 +10484,8 @@ self: super: with self; {
 
   nskeyedunarchiver = callPackage ../development/python-modules/nskeyedunarchiver { };
 
+  nsw-fuel-api-client = callPackage ../development/python-modules/nsw-fuel-api-client { };
+
   nsz = callPackage ../development/python-modules/nsz { };
 
   ntc-templates = callPackage ../development/python-modules/ntc-templates { };
