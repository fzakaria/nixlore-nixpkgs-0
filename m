From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.visionpluspython: init at 1.0.2
Date: Mon, 16 Feb 2026 21:24:31 +0000
Message-ID: <491163.patch.1bbbf826a63a@nixpkgs.nixlore.dev>
In-Reply-To: <491163@nixpkgs.nixlore.dev>
References: <491163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491163/commits/1bbbf826a63a116961fbda9260da69d563592e4b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../visionpluspython/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/visionpluspython/default.nix

diff --git a/pkgs/development/python-modules/visionpluspython/default.nix b/pkgs/development/python-modules/visionpluspython/default.nix
new file mode 100644
index 000000000000..f897598459f3
--- /dev/null
+++ b/pkgs/development/python-modules/visionpluspython/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  pyjwt,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "visionpluspython";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9tHjRWMVxi1diPlKGPXLRgi5rkuAXskStUBIqfO0oh4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pyjwt
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "visionpluspython" ];
+
+  meta = {
+    description = "Python API wrapper for Watts Vision+ smart home system";
+    homepage = "https://github.com/Watts-Digital/visionpluspython";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4914e8bfc734..ddfa22d889fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20480,6 +20480,8 @@ self: super: with self; {
 
   viser = callPackage ../development/python-modules/viser { };
 
+  visionpluspython = callPackage ../development/python-modules/visionpluspython { };
+
   visions = callPackage ../development/python-modules/visions { };
 
   visitor = callPackage ../development/python-modules/visitor { };
