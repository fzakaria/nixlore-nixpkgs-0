From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.pylibsrtp: init at 0.7.0
Date: Thu, 17 Jul 2025 14:07:47 +0000
Message-ID: <426114.patch.76f81bc85df9@nixpkgs.nixlore.dev>
In-Reply-To: <426114@nixpkgs.nixlore.dev>
References: <426114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426114/commits/76f81bc85df97750d8abe4211f830b581d7002cc
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylibsrtp/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylibsrtp/default.nix

diff --git a/pkgs/development/python-modules/pylibsrtp/default.nix b/pkgs/development/python-modules/pylibsrtp/default.nix
new file mode 100644
index 000000000000..4c3c503e0758
--- /dev/null
+++ b/pkgs/development/python-modules/pylibsrtp/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, cffi
+, srtp
+}:
+buildPythonPackage rec {
+  pname = "pylibsrtp";
+  version = "0.7.0";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-4a5BXvH5Z7oICpVRvpoHJs4F2PTNksEJXauA7WkuxXc=";
+  };
+  nativeBuildInputs = [ setuptools cffi ];
+  buildInputs = [ srtp ];
+  propagatedBuildInputs = [ cffi ];
+  pythonImportsCheck = [ "pylibsrtp" ];
+  meta = {
+    description = "Python bindings for libsrtp";
+    homepage = "https://github.com/aiortc/pylibsrtp";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9c01a6bdcae..f226210427ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13069,6 +13069,8 @@ self: super: with self; {
 
   pylibrespot-java = callPackage ../development/python-modules/pylibrespot-java { };
 
+  pylibsrtp = callPackage ../development/python-modules/pylibsrtp { };
+
   pylink-square = callPackage ../development/python-modules/pylink-square { };
 
   pylint = callPackage ../development/python-modules/pylint { };
