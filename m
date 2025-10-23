From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stablehash: init at 0.2.4
Date: Thu, 23 Oct 2025 21:31:18 +0000
Message-ID: <455031.patch.a191bd6f4451@nixpkgs.nixlore.dev>
In-Reply-To: <455031@nixpkgs.nixlore.dev>
References: <455031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455031/commits/a191bd6f44514ebb27f01e6f4bad745658d7ee48
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stablehash/default.nix     | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/stablehash/default.nix

diff --git a/pkgs/development/python-modules/stablehash/default.nix b/pkgs/development/python-modules/stablehash/default.nix
new file mode 100644
index 000000000000..28877fc1a394
--- /dev/null
+++ b/pkgs/development/python-modules/stablehash/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  hatchling,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "stablehash";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I5JTa99qew3g2susXV4c/LA038Bb5cHAa/tdAShYybU=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "stablehash" ];
+
+  meta = {
+    description = "Stable hashing library for Python";
+    homepage = "https://pypi.org/project/stablehash/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siraben ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4481f6a38c4e..e881440853d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17580,6 +17580,8 @@ self: super: with self; {
 
   stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
 
+  stablehash = callPackage ../development/python-modules/stablehash { };
+
   stack-data = callPackage ../development/python-modules/stack-data { };
 
   stackprinter = callPackage ../development/python-modules/stackprinter { };
