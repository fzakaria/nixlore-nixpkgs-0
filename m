From: "Sig Lange" <sig.lange@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.simperium3: init at 0.1.5
Date: Mon, 21 Jul 2025 19:31:00 +0000
Message-ID: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
In-Reply-To: <427228@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228/commits/fd12678744fa01b01b0441aca06b043ee6b26c0d
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sncli/package.nix             | 10 +++---
 .../python-modules/simperium3/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 39 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/simperium3/default.nix

diff --git a/pkgs/by-name/sn/sncli/package.nix b/pkgs/by-name/sn/sncli/package.nix
index 0b0aa57db670..6cf09230b69e 100644
--- a/pkgs/by-name/sn/sncli/package.nix
+++ b/pkgs/by-name/sn/sncli/package.nix
@@ -1,8 +1,7 @@
 {
-  fetchFromGitHub,
   lib,
   python3Packages,
-  ...
+  fetchFromGitHub,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "sncli";
@@ -12,17 +11,16 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "insanum";
     repo = "sncli";
-    rev = "0.4.4";
+    tag = version;
     hash = "sha256-Ldm8oQdJvZXjD2ZdnkK+HZjMkbDXGkJSkai3iuhNziw";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
-    urwid
     requests
     simperium3
-    setuptools
+    urwid
   ];
 
   pythonImportsCheck = [ "simplenote_cli" ];
diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
new file mode 100644
index 000000000000..0ca9d3e887b6
--- /dev/null
+++ b/pkgs/development/python-modules/simperium3/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  requests,
+  setuptools,
+  fetchPypi,
+}:
+buildPythonPackage rec {
+  pname = "Simperium3";
+  version = "0.1.5";
+  pyproject = true;
+
+  # No tags on the GitHub repo.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eLgYa+GIaa1f2F6D3VDsK5StT0c9D22fneOYoQEU0Tc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "simperium" ];
+
+  meta = {
+    description = "Simperium client library for Python";
+    homepage = "https://github.com/Simperium/simperium-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmonsays ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c97b2259a0..045d025eb60e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16369,6 +16369,8 @@ self: super: with self; {
 
   simber = callPackage ../development/python-modules/simber { };
 
+  simperium3 = callPackage ../development/python-modules/simperium3 { };
+
   simpful = callPackage ../development/python-modules/simpful { };
 
   simple-dftd3 = callPackage ../development/libraries/science/chemistry/simple-dftd3/python.nix {
