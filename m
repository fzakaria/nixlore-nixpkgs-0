From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dftd4: init at 3.7.0
Date: Mon, 06 Oct 2025 13:50:37 +0000
Message-ID: <449145.patch.753e58e99ce0@nixpkgs.nixlore.dev>
In-Reply-To: <449145@nixpkgs.nixlore.dev>
References: <449145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449145/commits/753e58e99ce081aa695ba0a5add9f8f97027a414
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dftd4/python.nix   | 45 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  4 +++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/df/dftd4/python.nix

diff --git a/pkgs/by-name/df/dftd4/python.nix b/pkgs/by-name/df/dftd4/python.nix
new file mode 100644
index 000000000000..6ed63ca10492
--- /dev/null
+++ b/pkgs/by-name/df/dftd4/python.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  meson-python,
+  ninja,
+  setuptools,
+  pkg-config,
+  dftd4,
+  cffi,
+  numpy,
+}:
+
+buildPythonPackage {
+  inherit (dftd4)
+    pname
+    version
+    src
+    meta
+    ;
+
+  pyproject = true;
+
+  buildInputs = [ dftd4 ];
+
+  nativeBuildInputs = [
+    pkg-config
+    ninja
+  ];
+
+  build-system = [
+    meson-python
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+    numpy
+  ];
+
+  preConfigure = ''
+    cd python
+  '';
+
+  pythonImportsCheck = [ "dftd4" ];
+  doCheck = true;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05ae537ebe0e..7b5a467ee871 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3653,6 +3653,10 @@ self: super: with self; {
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
+  dftd4 = callPackage ../by-name/df/dftd4/python.nix {
+    inherit (pkgs) dftd4;
+  };
+
   diagrams = callPackage ../development/python-modules/diagrams { };
 
   diceware = callPackage ../development/python-modules/diceware { };
