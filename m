From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.electrum-ecc: init at 0.0.5
Date: Fri, 18 Jul 2025 10:37:20 +0000
Message-ID: <426336.patch.60b8613e218e@nixpkgs.nixlore.dev>
In-Reply-To: <426336@nixpkgs.nixlore.dev>
References: <426336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426336/commits/60b8613e218ea9b66b4b27394e6cc97bd1748e22
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/electrum-ecc/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/electrum-ecc/default.nix

diff --git a/pkgs/development/python-modules/electrum-ecc/default.nix b/pkgs/development/python-modules/electrum-ecc/default.nix
new file mode 100644
index 000000000000..15595435f24e
--- /dev/null
+++ b/pkgs/development/python-modules/electrum-ecc/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pkgs,
+  pytestCheckHook,
+}:
+
+let
+  libsecp256k1_name =
+    if stdenv.hostPlatform.isLinux then
+      "libsecp256k1.so.{v}"
+    else if stdenv.hostPlatform.isDarwin then
+      "libsecp256k1.{v}.dylib"
+    else
+      "libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}";
+in
+buildPythonPackage rec {
+  pname = "electrum-ecc";
+  version = "0.0.5";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchPypi {
+    pname = "electrum_ecc";
+    inherit version;
+    hash = "sha256-9zO4WWoPeyXINx0Ir2Hvece4cdW0DwWluV0tBesvt9I=";
+  };
+
+  env = {
+    # Prevent compilation of the C extension as we use the system library instead.
+    ELECTRUM_ECC_DONT_COMPILE = "1";
+  };
+
+  postPatch = ''
+    # remove bundled libsecp256k1
+    rm -rf libsecp256k1/
+    # use the system library instead
+    substituteInPlace ./src/electrum_ecc/ecc_fast.py \
+      --replace-fail ${libsecp256k1_name} ${pkgs.secp256k1}/lib/libsecp256k1${stdenv.hostPlatform.extensions.sharedLibrary}
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "electrum_ecc" ];
+
+  meta = with lib; {
+    description = "Pure python ctypes wrapper for libsecp256k1";
+    homepage = "https://github.com/spesmilo/electrum-ecc";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..0b0b04cb322e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4549,6 +4549,8 @@ self: super: with self; {
 
   elasticsearchdsl = self.elasticsearch-dsl;
 
+  electrum-ecc = callPackage ../development/python-modules/electrum-ecc { };
+
   elegy = callPackage ../development/python-modules/elegy { };
 
   elementpath = callPackage ../development/python-modules/elementpath { };
