From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opencc: init at 1.1.9
Date: Tue, 19 Aug 2025 05:08:03 +0000
Message-ID: <434906.patch.996181d3259c@nixpkgs.nixlore.dev>
In-Reply-To: <434906@nixpkgs.nixlore.dev>
References: <434906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434906/commits/996181d3259cf1550779e2af9c762dba64e9deb9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opencc/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/opencc/default.nix

diff --git a/pkgs/development/python-modules/opencc/default.nix b/pkgs/development/python-modules/opencc/default.nix
new file mode 100644
index 000000000000..2a4c7fa01611
--- /dev/null
+++ b/pkgs/development/python-modules/opencc/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cmake,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "opencc";
+  version = "1.1.9";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "opencc";
+    inherit version;
+    hash = "sha256-itcig3MpUTAzkPrjOhztqYrJsDNoqPKRLtyTTXQHfko=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    setuptools
+    wheel
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [
+    "opencc"
+  ];
+
+  meta = {
+    description = "Python bindings for OpenCC (Conversion between Traditional and Simplified Chinese)";
+    homepage = "https://github.com/BYVoid/OpenCC";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ siraben ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5566867bdfd2..f476d2b81a6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10761,6 +10761,8 @@ self: super: with self; {
 
   opencamlib = callPackage ../development/python-modules/opencamlib { };
 
+  opencc = callPackage ../development/python-modules/opencc { };
+
   opencensus = callPackage ../development/python-modules/opencensus { };
 
   opencensus-context = callPackage ../development/python-modules/opencensus-context { };
