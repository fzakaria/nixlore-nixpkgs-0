From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynetio: init at 0.1.8
Date: Tue, 12 Aug 2025 05:26:51 +0000
Message-ID: <432994.patch.e370730f131a@nixpkgs.nixlore.dev>
In-Reply-To: <432994@nixpkgs.nixlore.dev>
References: <432994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432994/commits/e370730f131a975394d0195c3fc63db5f0383f4a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynetio/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynetio/default.nix

diff --git a/pkgs/development/python-modules/pynetio/default.nix b/pkgs/development/python-modules/pynetio/default.nix
new file mode 100644
index 000000000000..c2c7652c6856
--- /dev/null
+++ b/pkgs/development/python-modules/pynetio/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pythonAtLeast,
+  standard-telnetlib,
+}:
+
+buildPythonPackage rec {
+  pname = "pynetio";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SSe6OHubWszOTnwytL/3GhzD4lGIz9kxS75kuJv7vKA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = lib.optionals (pythonAtLeast "3.13") [ standard-telnetlib ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pynetio" ];
+
+  meta = {
+    description = "Binding library for Koukaam netio devices";
+    homepage = "https://github.com/wookiesh/pynetio";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..65d20c9d0492 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13382,6 +13382,8 @@ self: super: with self; {
 
   pynetgear = callPackage ../development/python-modules/pynetgear { };
 
+  pynetio = callPackage ../development/python-modules/pynetio { };
+
   pynfsclient = callPackage ../development/python-modules/pynfsclient { };
 
   pyngo = callPackage ../development/python-modules/pyngo { };
