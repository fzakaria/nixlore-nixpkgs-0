From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pentapy: init at 1.4.1
Date: Sun, 16 Nov 2025 19:39:22 +0000
Message-ID: <462338.patch.725f0f39c650@nixpkgs.nixlore.dev>
In-Reply-To: <462338@nixpkgs.nixlore.dev>
References: <462338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462338/commits/725f0f39c65037d6e27eeaa2b9bf6e5816385aaa
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pentapy/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pentapy/default.nix

diff --git a/pkgs/development/python-modules/pentapy/default.nix b/pkgs/development/python-modules/pentapy/default.nix
new file mode 100644
index 000000000000..10132fe67107
--- /dev/null
+++ b/pkgs/development/python-modules/pentapy/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  numpy,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pentapy";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GeoStat-Framework";
+    repo = "pentapy";
+    tag = "v${version}";
+    hash = "sha256-lw512rZCrwumDunoWFfd0HxCv0HAn/bAmIz8l8VeBP8=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "A Python toolbox for pentadiagonal linear systems";
+    homepage = "https://github.com/GeoStat-Framework/pentapy";
+    changelog = "https://github.com/GeoStat-Framework/pentapy/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcace84c7fdc..445c77c2d46c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11800,6 +11800,8 @@ self: super: with self; {
 
   pendulum = callPackage ../development/python-modules/pendulum { };
 
+  pentapy = callPackage ../development/python-modules/pentapy { };
+
   pep440 = callPackage ../development/python-modules/pep440 { };
 
   pep517 = callPackage ../development/python-modules/pep517 { };
