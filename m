From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-ripple-api: init at 0.0.3
Date: Wed, 20 Aug 2025 04:27:31 +0000
Message-ID: <435165.patch.fba28231b35a@nixpkgs.nixlore.dev>
In-Reply-To: <435165@nixpkgs.nixlore.dev>
References: <435165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435165/commits/fba28231b35a04aead556c064544643bf378455e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-ripple-api/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-ripple-api/default.nix

diff --git a/pkgs/development/python-modules/python-ripple-api/default.nix b/pkgs/development/python-modules/python-ripple-api/default.nix
new file mode 100644
index 000000000000..c62b009b870b
--- /dev/null
+++ b/pkgs/development/python-modules/python-ripple-api/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-ripple-api";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hlgc7swcCimpQueyxuy/zvr6WdBHWnjnqHTS/cUghss=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # No tests in the package
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyripple" ];
+
+  meta = {
+    description = "Python API for interacting with ripple.com";
+    homepage = "https://github.com/nkgilley/python-ripple-api";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2df3ddcf44b..565d03893443 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14899,6 +14899,8 @@ self: super: with self; {
 
   python-registry = callPackage ../development/python-modules/python-registry { };
 
+  python-ripple-api = callPackage ../development/python-modules/python-ripple-api { };
+
   python-roborock = callPackage ../development/python-modules/python-roborock { };
 
   python-rtmidi = callPackage ../development/python-modules/python-rtmidi { };
