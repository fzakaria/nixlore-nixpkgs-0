From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.bce-python-sdk: init at 0.9.46
Date: Tue, 28 Oct 2025 00:05:47 +0000
Message-ID: <456329.patch.c42c9df3607b@nixpkgs.nixlore.dev>
In-Reply-To: <456329@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329/commits/c42c9df3607b17badd623581e380d779242d34db
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bce-python-sdk/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/bce-python-sdk/default.nix

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
new file mode 100644
index 000000000000..cc2a0c2c15e5
--- /dev/null
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonAtLeast,
+  fetchPypi,
+  setuptools,
+  future,
+  pycryptodome,
+  six,
+}:
+
+let
+  version = "0.9.46";
+in
+buildPythonPackage {
+  pname = "bce-python-sdk";
+  inherit version;
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.13";
+
+  src = fetchPypi {
+    pname = "bce_python_sdk";
+    inherit version;
+    hash = "sha256-S/AbIubRcszZSqIB+LxvKpjQ2keEFg53z6z8xxwmhr4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    future
+    pycryptodome
+    six
+  ];
+
+  pythonImportsCheck = [ "baidubce" ];
+
+  meta = {
+    description = "Baidu Cloud Engine SDK for python";
+    homepage = "https://pypi.org/project/bce-python-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ddad1006871a..ca8b124ab4c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -582,6 +582,8 @@ self: super: with self; {
 
   airtouch5py = callPackage ../development/python-modules/airtouch5py { };
 
+  aistudio-sdk = callPackage ../development/python-modules/aistudio-sdk { };
+
   ajpy = callPackage ../development/python-modules/ajpy { };
 
   ajsonrpc = callPackage ../development/python-modules/ajsonrpc { };
@@ -1798,6 +1800,8 @@ self: super: with self; {
 
   bcdoc = callPackage ../development/python-modules/bcdoc { };
 
+  bce-python-sdk = callPackage ../development/python-modules/bce-python-sdk { };
+
   bcf = callPackage ../development/python-modules/bcf { };
 
   bcg = callPackage ../development/python-modules/bcg { };
