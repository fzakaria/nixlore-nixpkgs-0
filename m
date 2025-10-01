From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.asap3: init at 3.13.9
Date: Wed, 01 Oct 2025 08:43:11 +0000
Message-ID: <447677.patch.e74deccf5cd3@nixpkgs.nixlore.dev>
In-Reply-To: <447677@nixpkgs.nixlore.dev>
References: <447677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447677/commits/e74deccf5cd36e8f491a7264289276258e7f3ced
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asap3/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/asap3/default.nix

diff --git a/pkgs/development/python-modules/asap3/default.nix b/pkgs/development/python-modules/asap3/default.nix
new file mode 100644
index 000000000000..ce38495e3b20
--- /dev/null
+++ b/pkgs/development/python-modules/asap3/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "asap3";
+  version = "3.13.9";
+
+  build-system = [ setuptools ];
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oi5rr5k1YhtmpHm0sbIlkycqslI/yT99qmQysUfqmmQ=";
+  };
+
+  nativeBuildInputs = [ which ];
+
+  dependencies = [
+    numpy
+    ase
+  ];
+
+  meta = {
+    description = "ASAP - As Soon As Possible, Accelerated Simuations and Potentials";
+    homepage = "https://asap3.readthedocs.io/en/latest/index.html";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ sh4k095 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf17237c5b1..b62eeda0343f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -929,6 +929,8 @@ self: super: with self; {
 
   asana = callPackage ../development/python-modules/asana { };
 
+  asap3 = callPackage ../development/python-modules/asap3 { };
+
   ascii-magic = callPackage ../development/python-modules/ascii-magic { };
 
   asciimatics = callPackage ../development/python-modules/asciimatics { };
