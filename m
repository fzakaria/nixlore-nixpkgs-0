From: "JollyDevelopment" <jolly.development@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unrar2-cffi: init at 0.4.1
Date: Mon, 10 Nov 2025 18:58:05 +0000
Message-ID: <460428.patch.416359facaa0@nixpkgs.nixlore.dev>
In-Reply-To: <460428@nixpkgs.nixlore.dev>
References: <460428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460428/commits/416359facaa0ab71ca5b1151dfb3f5f6f85db7cc
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unrar2-cffi/default.nix    | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/unrar2-cffi/default.nix

diff --git a/pkgs/development/python-modules/unrar2-cffi/default.nix b/pkgs/development/python-modules/unrar2-cffi/default.nix
new file mode 100644
index 000000000000..e5eeb0a7b941
--- /dev/null
+++ b/pkgs/development/python-modules/unrar2-cffi/default.nix
@@ -0,0 +1,62 @@
+{
+  buildPythonPackage,
+  cffi,
+  fetchPypi,
+  lib,
+  nix-update-script,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "unrar2-cffi";
+  version = "0.4.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "unrar2_cffi";
+    hash = "sha256-P+MXSmoMiIkk42MEYoJq9Okd1JTVwEPLCjGGXrnpyDM=";
+  };
+
+  build-system = [
+    cffi
+    setuptools
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -r unrar
+  '';
+
+  pythonImportsCheck = [
+    "unrar.cffi"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Read RAR file from python -- cffi edition";
+    homepage = "https://github.com/noaione/unrar2-cffi";
+    changelog = "https://github.com/noaione/unrar2-cffi/releases/tag/v${version}";
+    license = with lib; [
+      licenses.asl20
+      licenses.unfreeRedistributable # for including unrar
+    ];
+    maintainers = [
+      lib.maintainers.jwillikers
+      lib.maintainers.JollyDevelopment
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73218fa9dca5..f670afdff738 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20066,6 +20066,8 @@ self: super: with self; {
 
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
+  unrar2-cffi = callPackage ../development/python-modules/unrar2-cffi { };
+
   unrardll = callPackage ../development/python-modules/unrardll { };
 
   unrpa = callPackage ../development/python-modules/unrpa { };
