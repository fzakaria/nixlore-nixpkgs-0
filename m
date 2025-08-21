From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pylibsrtp: init at 0.7.0
Date: Thu, 21 Aug 2025 08:07:58 +0000
Message-ID: <435507.patch.b6870331fda8@nixpkgs.nixlore.dev>
In-Reply-To: <435507@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507/commits/b6870331fda89f728d0351723bea7586ed9233c9
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylibsrtp/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylibsrtp/default.nix

diff --git a/pkgs/development/python-modules/pylibsrtp/default.nix b/pkgs/development/python-modules/pylibsrtp/default.nix
new file mode 100644
index 000000000000..f2df5ec7b07d
--- /dev/null
+++ b/pkgs/development/python-modules/pylibsrtp/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  cffi,
+  srtp,
+}:
+
+buildPythonPackage rec {
+  pname = "pylibsrtp";
+  version = "0.7.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4a5BXvH5Z7oICpVRvpoHJs4F2PTNksEJXauA7WkuxXc=";
+  };
+
+  build-system = [
+    setuptools
+    cffi
+  ];
+  buildInputs = [ srtp ];
+
+  dependencies = [ cffi ];
+
+  pythonImportsCheck = [ "pylibsrtp" ];
+
+  meta = {
+    description = "Python bindings for libsrtp";
+    homepage = "https://github.com/aiortc/pylibsrtp";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey-ks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26e5004b18e0..047ead9dfb73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13258,6 +13258,8 @@ self: super: with self; {
 
   pylibrespot-java = callPackage ../development/python-modules/pylibrespot-java { };
 
+  pylibsrtp = callPackage ../development/python-modules/pylibsrtp { };
+
   pylink-square = callPackage ../development/python-modules/pylink-square { };
 
   pylint = callPackage ../development/python-modules/pylint { };
