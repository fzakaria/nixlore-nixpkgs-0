From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyoprf: init at 0.7.1
Date: Mon, 11 Aug 2025 15:53:09 +0000
Message-ID: <432855.patch.1631285382b4@nixpkgs.nixlore.dev>
In-Reply-To: <432855@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855/commits/1631285382b4938f87abe003c729d2fa30d99fad
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyoprf/default.nix         | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyoprf/default.nix

diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
new file mode 100644
index 000000000000..317533daa588
--- /dev/null
+++ b/pkgs/development/python-modules/pyoprf/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  liboprf,
+  setuptools,
+  pysodium,
+  securestring,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyoprf";
+  pyproject = true;
+
+  inherit (liboprf)
+    version
+    src
+    ;
+
+  postPatch =
+    let
+      soext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      substituteInPlace ./pyoprf/__init__.py --replace-fail \
+        "ctypes.util.find_library('oprf') or ctypes.util.find_library('liboprf')" "'${lib.getLib liboprf}/lib/liboprf${soext}'"
+    '';
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pysodium
+    securestring
+  ];
+
+  pythonImportsCheck = [ "pyoprf" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/test.py" ];
+
+  meta = {
+    inherit (liboprf.meta)
+      description
+      homepage
+      changelog
+      license
+      teams
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed904bfd451f..ee90764b4e6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13508,6 +13508,8 @@ self: super: with self; {
 
   pyoppleio-legacy = callPackage ../development/python-modules/pyoppleio-legacy { };
 
+  pyoprf = callPackage ../development/python-modules/pyoprf { };
+
   pyorc = callPackage ../development/python-modules/pyorc { };
 
   pyorthanc = callPackage ../development/python-modules/pyorthanc { };
