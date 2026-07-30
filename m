From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pystalk: init at 0.8.1
Date: Thu, 30 Jul 2026 07:43:11 +0000
Message-ID: <547337.patch.d875e9c8e8d2@nixpkgs.nixlore.dev>
In-Reply-To: <547337@nixpkgs.nixlore.dev>
References: <547337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547337/commits/d875e9c8e8d2b67b4285ca0f4f3222165d85fb65
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystalk/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pystalk/default.nix

diff --git a/pkgs/development/python-modules/pystalk/default.nix b/pkgs/development/python-modules/pystalk/default.nix
new file mode 100644
index 000000000000..386aaa6cee9b
--- /dev/null
+++ b/pkgs/development/python-modules/pystalk/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  fetchPypi,
+  pyyaml,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pystalk";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "NUCCllxw4egR4OLUDv+c8D1ie67YnB8RjqZ2bXzepYE=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false; # no tests
+
+  dependencies = [
+    attrs
+    pyyaml
+  ];
+
+  meta = {
+    description = "Simple Python Beanstalkd client";
+    homepage = "https://github.com/easypost/pystalk";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ jbcrail ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5752ba8a10eb..28d0fa86b33e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15939,6 +15939,8 @@ self: super: with self; {
 
   pystache = callPackage ../development/python-modules/pystache { };
 
+  pystalk = callPackage ../development/python-modules/pystalk { };
+
   pystardict = callPackage ../development/python-modules/pystardict { };
 
   pystatgrab = callPackage ../development/python-modules/pystatgrab { };
