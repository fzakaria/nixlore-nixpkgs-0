From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycayennelpp: init at 2.4.0
Date: Sat, 09 Aug 2025 20:21:11 +0000
Message-ID: <432342.patch.e56b72e772f4@nixpkgs.nixlore.dev>
In-Reply-To: <432342@nixpkgs.nixlore.dev>
References: <432342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432342/commits/e56b72e772f4587b990afcfae143b4c5b35402da
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycayennelpp/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycayennelpp/default.nix

diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
new file mode 100644
index 000000000000..70cc78370db0
--- /dev/null
+++ b/pkgs/development/python-modules/pycayennelpp/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "pycayennelpp";
+  version = "2.4.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1cc6lz28aa57gs74767xyd3i370lwx046yb5a1nfch6fk3kf7xdx";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+  ];
+
+  # Patch setup.py to remove pytest-runner
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-runner"' ""
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python library for Cayenne Low Power Payload";
+    homepage = "https://github.com/smlng/pycayennelpp";
+    license = licenses.mit;
+    maintainers = [ lib.maintainers.haylin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..64569a53cdf5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12499,6 +12499,8 @@ self: super: with self; {
 
   pycategories = callPackage ../development/python-modules/pycategories { };
 
+  pycayennelpp = callPackage ../development/python-modules/pycayennelpp { };
+
   pycddl = callPackage ../development/python-modules/pycddl { };
 
   pycdio = callPackage ../development/python-modules/pycdio { };
