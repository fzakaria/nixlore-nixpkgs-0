From: "zacoons" <zac@zacoons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages: add gplugins
Date: Mon, 27 Apr 2026 00:23:45 +0000
Message-ID: <513822.patch.b8d6d1b859d2@nixpkgs.nixlore.dev>
In-Reply-To: <513822@nixpkgs.nixlore.dev>
References: <513822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513822/commits/b8d6d1b859d20238edf1c41f5cc5eec708e0d04b
X-GitHub-Login: zacoons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gplugins/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/gplugins/default.nix

diff --git a/pkgs/development/python-modules/gplugins/default.nix b/pkgs/development/python-modules/gplugins/default.nix
new file mode 100644
index 000000000000..46fd384383d4
--- /dev/null
+++ b/pkgs/development/python-modules/gplugins/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  flit-core,
+
+  # dependencies
+  gdsfactory,
+  pint,
+  tqdm,
+  numpy,
+  xarray,
+}:
+buildPythonPackage rec {
+  pname = "gplugins";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gdsfactory";
+    repo = "gplugins";
+    tag = "v${version}";
+    hash = "sha256-mA89ufi0zXWVpbIPwbYESXEt6LBDycPIwTK7hvgDCkM=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    gdsfactory
+    pint
+    tqdm
+    numpy
+    xarray
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+    "xarray"
+  ];
+
+  # tests require >32GB of RAM
+  doCheck = false;
+
+  pythonImportsCheck = [ "gplugins" ];
+
+  meta = {
+    description = "GDSFactory plugins";
+    homepage = "https://github.com/gdsfactory/gplugins";
+    changelog = "https://github.com/gdsfactory/gplugins/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3c9d96815be..f6be19d48581 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6090,6 +6090,8 @@ self: super: with self; {
 
   gdsfactory = callPackage ../development/python-modules/gdsfactory { };
 
+  gplugins = callPackage ../development/python-modules/gplugins { };
+
   gdstk = callPackage ../development/python-modules/gdstk { };
 
   ge25519 = callPackage ../development/python-modules/ge25519 { };
