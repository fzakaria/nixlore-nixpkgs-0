From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynormaliz: init at 2.24
Date: Fri, 27 Feb 2026 10:44:27 +0000
Message-ID: <494684.patch.70b64aa3921e@nixpkgs.nixlore.dev>
In-Reply-To: <494684@nixpkgs.nixlore.dev>
References: <494684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494684/commits/70b64aa3921e69a92c38bbc1c1aa573d6d6a9d10
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Normaliz/PyNormaliz/releases/tag/v2.24
---
 .../python-modules/pynormaliz/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynormaliz/default.nix

diff --git a/pkgs/development/python-modules/pynormaliz/default.nix b/pkgs/development/python-modules/pynormaliz/default.nix
new file mode 100644
index 000000000000..0fa6ad89fc3b
--- /dev/null
+++ b/pkgs/development/python-modules/pynormaliz/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  flint,
+  fetchPypi,
+  gmpxx,
+  normaliz,
+  setuptools,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "pynormaliz";
+  version = "2.24";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HpHN8kxXxEcsuPAXD+kEHoNm/H1ZjsIUthefYjn4iZw=";
+  };
+
+  buildInputs = [
+    flint
+    gmpxx
+    normaliz
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} tests/runtests.py
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "PyNormaliz" ];
+
+  meta = {
+    description = "Python interface to Normaliz";
+    homepage = "https://github.com/Normaliz/PyNormaliz";
+    changelog = "https://github.com/Normaliz/PyNormaliz/releases/tag/${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kilianar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a7c54cd3e5..2fe38d1c7c9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15551,6 +15551,8 @@ self: super: with self; {
 
   pynordpool = callPackage ../development/python-modules/pynordpool { };
 
+  pynormaliz = callPackage ../development/python-modules/pynormaliz { };
+
   pynput = callPackage ../development/python-modules/pynput { };
 
   pynputfix = callPackage ../development/python-modules/pynputfix { };
