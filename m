From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plumlightpad: init at 0.0.11
Date: Mon, 25 Aug 2025 03:19:10 +0000
Message-ID: <436659.patch.afc3818084c8@nixpkgs.nixlore.dev>
In-Reply-To: <436659@nixpkgs.nixlore.dev>
References: <436659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436659/commits/afc3818084c8ea0d4100059263f9e8853735530e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plumlightpad/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/plumlightpad/default.nix

diff --git a/pkgs/development/python-modules/plumlightpad/default.nix b/pkgs/development/python-modules/plumlightpad/default.nix
new file mode 100644
index 000000000000..b6d40f5f007b
--- /dev/null
+++ b/pkgs/development/python-modules/plumlightpad/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  standard-telnetlib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "plumlightpad";
+  version = "0.0.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5J+kk/fn45v/1WIsBuq6o7hivXkCaJ1Of7BLRf10rCk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    standard-telnetlib
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "plumlightpad" ];
+
+  meta = {
+    description = "A python package that interacts with the Plum Lightpad";
+    homepage = "https://github.com/heathbar/plum-lightpad-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..db40d877e9cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11831,6 +11831,8 @@ self: super: with self; {
 
   plumbum = callPackage ../development/python-modules/plumbum { };
 
+  plumlightpad = callPackage ../development/python-modules/plumlightpad { };
+
   pluthon = callPackage ../development/python-modules/pluthon { };
 
   plux = callPackage ../development/python-modules/plux { };
