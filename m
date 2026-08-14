From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pyemf3: init at 3.3
Date: Fri, 14 Aug 2026 10:12:34 +0000
Message-ID: <552608.patch.b5778c43a4c7@nixpkgs.nixlore.dev>
In-Reply-To: <552608@nixpkgs.nixlore.dev>
References: <552608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552608/commits/b5778c43a4c7c5db673676d189c76d7e815d9f4e
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyemf3 is a pure python module that provides bindings for an ECMA-234 compliant vector graphics library.  ECMA-234 is the published interface for the Windows GDI used in the Microsoft windows environment and, more importantly, natively supported by the OpenOffice suite of tools.
---
 .../python-modules/pyemf3/default.nix         | 68 +++++++++++++++++++
 .../pyemf3/python3-integer-division.patch     | 13 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyemf3/default.nix
 create mode 100644 pkgs/development/python-modules/pyemf3/python3-integer-division.patch

diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
new file mode 100644
index 000000000000..a2992d9a835e
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pyemf3";
+  version = "3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jeremysanders";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rIofdyT9XsWPViBbcNyLXxLBFMUeKxLE95axo8Ydvn8=";
+  };
+
+  build-system = [ setuptools ];
+
+  patches = [
+    ./python3-integer-division.patch
+  ];
+
+  postPatch = ''
+    for test in tests/*.py; do
+      if grep -q '^import pyemf$' "$test"; then
+        substituteInPlace "$test" \
+          --replace-fail "import pyemf" "import pyemf3 as pyemf"
+      fi
+    done
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    for expected in tests/orig/*.emf; do
+      testName="$(basename "$expected" .emf)"
+
+      python "tests/$testName.py"
+      cmp "$testName.emf" "$expected"
+
+      python - "$expected" "$testName.roundtrip.emf" <<'PY'
+    import sys
+    import pyemf3
+
+    metafile = pyemf3.EMF()
+    metafile.load(sys.argv[1])
+    metafile.save(sys.argv[2])
+    PY
+      cmp "$testName.roundtrip.emf" "$expected"
+    done
+
+    runHook postInstallCheck
+  '';
+
+  pythonImportsCheck = [ "pyemf3" ];
+
+  meta = with lib; {
+    description = "Pure Python Enhanced Metafile Library";
+    homepage = "https://github.com/jeremysanders/pyemf3/";
+    license = licenses.lgpl21Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ abkein ];
+  };
+})
diff --git a/pkgs/development/python-modules/pyemf3/python3-integer-division.patch b/pkgs/development/python-modules/pyemf3/python3-integer-division.patch
new file mode 100644
index 000000000000..8ca702a7961c
--- /dev/null
+++ b/pkgs/development/python-modules/pyemf3/python3-integer-division.patch
@@ -0,0 +1,13 @@
+--- a/pyemf3/dc.py
++++ b/pyemf3/dc.py
+@@ -128,8 +128,8 @@ class _DC:
+ 
+         self.setPhysicalSize(header.rclFrame)
+         if header.szlMicrometers[0]>0:
+-            self.ref_width=header.szlMicrometers[0]/10
+-            self.ref_height=header.szlMicrometers[1]/10
++            self.ref_width=header.szlMicrometers[0]//10
++            self.ref_height=header.szlMicrometers[1]//10
+         else:
+             self.ref_width=header.szlMillimeters[0]*100
+             self.ref_height=header.szlMillimeters[1]*100
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ff48339de26..a9cda2ac3360 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14932,6 +14932,8 @@ self: super: with self; {
 
   pyemd = callPackage ../development/python-modules/pyemd { };
 
+  pyemf3 = callPackage ../development/python-modules/pyemf3 { };
+
   pyemoncms = callPackage ../development/python-modules/pyemoncms { };
 
   pyemvue = callPackage ../development/python-modules/pyemvue { };
