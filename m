From: "LPbigFish" <lpbyblock@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ta-lib: init at 0.6.8
Date: Sun, 08 Feb 2026 18:23:17 +0000
Message-ID: <488412.patch.16afd644f6f1@nixpkgs.nixlore.dev>
In-Reply-To: <488412@nixpkgs.nixlore.dev>
References: <488412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412/commits/16afd644f6f1f1888bdcd3cfb6501dad2c38828d
X-GitHub-Login: LPbigFish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ta-lib/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/ta-lib/default.nix

diff --git a/pkgs/development/python-modules/ta-lib/default.nix b/pkgs/development/python-modules/ta-lib/default.nix
new file mode 100644
index 000000000000..078f9aa91273
--- /dev/null
+++ b/pkgs/development/python-modules/ta-lib/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  taLib,
+  cython,
+  numpy,
+  build,
+}:
+buildPythonPackage rec {
+  pname = "ta-lib-python";
+  version = "0.6.8";
+
+  src = fetchFromGitHub {
+    owner = "TA-Lib";
+    repo = "ta-lib-python";
+    rev = "v${version}";
+    sha256 = "fgi/TkXb6UdjA8YohraW1Xn7aOLbNdt01SfCzyU0a2Y=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+  ];
+
+  env = {
+    TA_INCLUDE_PATH = "${taLib}/include";
+    TA_LIBRARY_PATH = "${taLib}/lib";
+  };
+
+  buildInputs = [
+    taLib
+  ];
+
+  dependencies = [
+    numpy
+    build
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "talib" ];
+
+  meta = with lib; {
+    description = "Python bindings for TA-Lib";
+    homepage = "https://github.com/TA-Lib/ta-lib-python";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ lpbigfish ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ec00f4bb2a6..e337c78be5a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18589,6 +18589,8 @@ self: super: with self; {
 
   t61codec = callPackage ../development/python-modules/t61codec { };
 
+  ta-lib = callPackage ../development/python-modules/ta-lib { taLib = pkgs.ta-lib; };
+
   tabcmd = callPackage ../development/python-modules/tabcmd { };
 
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
