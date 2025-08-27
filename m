From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tapsaff: init at 0.2.1
Date: Wed, 27 Aug 2025 04:12:28 +0000
Message-ID: <437380.patch.4875da785dea@nixpkgs.nixlore.dev>
In-Reply-To: <437380@nixpkgs.nixlore.dev>
References: <437380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437380/commits/4875da785dea20b0e297f90ff6ecd46d93fc374f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tapsaff/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/tapsaff/default.nix

diff --git a/pkgs/development/python-modules/tapsaff/default.nix b/pkgs/development/python-modules/tapsaff/default.nix
new file mode 100644
index 000000000000..2aaf9182a3af
--- /dev/null
+++ b/pkgs/development/python-modules/tapsaff/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "tapsaff";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Q3VLbPsgXAYvZsjcW1m3lus2SFMjNJ8AmkcNK0THB6I=";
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
+  # Package does not have tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "tapsaff"
+  ];
+
+  meta = {
+    description = "Provides an API for requesting information from taps-aff.co.uk";
+    homepage = "https://github.com/bazwilliams/python-taps-aff";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57f028e1f2fe..cfb32ce420d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17801,6 +17801,8 @@ self: super: with self; {
 
   tappy = callPackage ../development/python-modules/tappy { };
 
+  tapsaff = callPackage ../development/python-modules/tapsaff { };
+
   tasklib = callPackage ../development/python-modules/tasklib { };
 
   taskw = callPackage ../development/python-modules/taskw { };
