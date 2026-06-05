From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyubx2: init at 1.3.1
Date: Fri, 05 Jun 2026 22:09:57 +0000
Message-ID: <528607.patch.ce329ff154ba@nixpkgs.nixlore.dev>
In-Reply-To: <528607@nixpkgs.nixlore.dev>
References: <528607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528607/commits/ce329ff154ba250d5f7ef729f14613db954de8ca
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrtcm/default.nix         | 37 ++++++++++++++++++
 .../python-modules/pyubx2/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrtcm/default.nix
 create mode 100644 pkgs/development/python-modules/pyubx2/default.nix

diff --git a/pkgs/development/python-modules/pyrtcm/default.nix b/pkgs/development/python-modules/pyrtcm/default.nix
new file mode 100644
index 000000000000..789e91f43490
--- /dev/null
+++ b/pkgs/development/python-modules/pyrtcm/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pynmeagps,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrtcm";
+  version = "1.1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "semuconsulting";
+    repo = "pyrtcm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hRfz+S4e+qhMP2YvfFDD9MKrTq2QxaNZFxoX0k2divk=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    pynmeagps
+  ];
+
+  pythonImportsCheck = [
+    "pyrtcm"
+  ];
+
+  meta = {
+    description = "Python library for parsing RTCM 3 protocol messages";
+    homepage = "https://github.com/semuconsulting/pyrtcm";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ luz ];
+  };
+})
diff --git a/pkgs/development/python-modules/pyubx2/default.nix b/pkgs/development/python-modules/pyubx2/default.nix
new file mode 100644
index 000000000000..d4bfcb3af2e7
--- /dev/null
+++ b/pkgs/development/python-modules/pyubx2/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pynmeagps,
+  pyrtcm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyubx2";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "semuconsulting";
+    repo = "pyubx2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bb/RLpVP2yd3ybKiiTEzogiYRpi3H9zbxs9lYylaaXI=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [
+    pynmeagps
+    pyrtcm
+  ];
+
+  pythonImportsCheck = [
+    "pyubx2"
+  ];
+
+  meta = {
+    description = "Python library for parsing and generating UBX GPS/GNSS protocol messages";
+    homepage = "https://github.com/semuconsulting/pyubx2";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ luz ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b57c874c478..9de7f247886a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15190,6 +15190,8 @@ self: super: with self; {
 
   pyrss2gen = callPackage ../development/python-modules/pyrss2gen { };
 
+  pyrtcm = callPackage ../development/python-modules/pyrtcm { };
+
   pyrtlsdr = callPackage ../development/python-modules/pyrtlsdr { };
 
   pyrympro = callPackage ../development/python-modules/pyrympro { };
@@ -16512,6 +16514,8 @@ self: super: with self; {
 
   pyu2f = callPackage ../development/python-modules/pyu2f { };
 
+  pyubx2 = callPackage ../development/python-modules/pyubx2 { };
+
   pyuca = callPackage ../development/python-modules/pyuca { };
 
   pyudev = callPackage ../development/python-modules/pyudev { inherit (pkgs) udev; };
