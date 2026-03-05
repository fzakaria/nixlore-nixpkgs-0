From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.pyxdia: init at 0.1.0
Date: Thu, 05 Mar 2026 12:05:47 +0000
Message-ID: <496866.patch.4f7c4814060f@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/4f7c4814060f42b2d4b7d6678a6411f9e003f2be
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxdia/default.nix         | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxdia/default.nix

diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
new file mode 100644
index 000000000000..db9335723d10
--- /dev/null
+++ b/pkgs/development/python-modules/pyxdia/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  pythonOlder,
+  setuptools,
+  blink,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyxdia";
+  version = "0.1.0";
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "mborgerson";
+    repo = "xdia";
+    tag = "v${version}";
+    hash = "sha256-VfA4xaszdd8ZhPdbEsawDzzl2F4tM4vk8uQIuDpULE0=";
+  };
+
+  xdia = fetchzip {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdia.zip";
+    stripRoot = false;
+    hash = "sha256-/r60NLacyL92drPpligmom5Eb3wNfzTJ0M0cieu7Ouw=";
+  };
+
+  xdialdr = fetchzip {
+    url = "https://github.com/mborgerson/xdia/releases/download/v${version}/xdialdr.tar.xz";
+    stripRoot = false;
+    hash = "sha256-rt2CF/p1jjWME9OPNyi+qmXPFmWxz4IS434n+Hb/8B4=";
+  };
+
+  pyproject = true;
+  sourceRoot = "${src.name}/pyxdia";
+
+  postPatch = ''
+    mkdir pyxdia/bin
+    cp $xdia/* pyxdia/bin
+    cp $xdialdr/* pyxdia/bin
+  ''
+  + lib.optionalString (with stdenv.hostPlatform; !isLinux || !isx86_64) ''
+    ln -s ${lib.getExe blink} pyxdia/bin
+  ''
+  + ''
+    rm pyxdia/bin/*.txt
+  '';
+
+  build-system = [ setuptools ];
+
+  PDB_TEST_FILES = "${src}/tests";
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyxdia" ];
+
+  meta = {
+    description = "Extract useful program information from PDB files";
+    homepage = "https://github.com/mborgerson/xdia";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ misaka18931 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63dce2bd4b6d..4f996358290f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16148,6 +16148,8 @@ self: super: with self; {
 
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
+  pyxdia = callPackage ../development/python-modules/pyxdia { };
+
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
 
   pyxiaomigateway = callPackage ../development/python-modules/pyxiaomigateway { };
