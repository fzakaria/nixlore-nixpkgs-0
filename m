From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.london-tube-status: init at 0.6.1
Date: Wed, 06 Aug 2025 05:46:47 +0000
Message-ID: <431359.patch.84ceb1eb71bb@nixpkgs.nixlore.dev>
In-Reply-To: <431359@nixpkgs.nixlore.dev>
References: <431359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431359/commits/84ceb1eb71bb70eca7822682c2305d1fa1912d80
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../london-tube-status/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/london-tube-status/default.nix

diff --git a/pkgs/development/python-modules/london-tube-status/default.nix b/pkgs/development/python-modules/london-tube-status/default.nix
new file mode 100644
index 000000000000..9815ff0ede92
--- /dev/null
+++ b/pkgs/development/python-modules/london-tube-status/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "london-tube-status";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "robmarkcole";
+    repo = "London-tube-status";
+    tag = version;
+    hash = "sha256-bdkGDVWcyJXH21qGrdJnSa4IW2kJskFTJ5ye6M6eOz4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  # Tests are currently broken
+  # https://github.com/robmarkcole/London-tube-status/issues/7
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "london_tube_status"
+  ];
+
+  meta = {
+    description = "Parse London tube data from TFL into a dictionary";
+    homepage = "https://github.com/robmarkcole/London-tube-status";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f2eed67669f..5566867bdfd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8663,6 +8663,8 @@ self: super: with self; {
 
   lomond = callPackage ../development/python-modules/lomond { };
 
+  london-tube-status = callPackage ../development/python-modules/london-tube-status { };
+
   loompy = callPackage ../development/python-modules/loompy { };
 
   loopy = callPackage ../development/python-modules/loopy { };
