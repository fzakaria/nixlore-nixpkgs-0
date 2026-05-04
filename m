From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgpack-numpy-opentensor: init at 0.5.0
Date: Mon, 04 May 2026 01:08:51 +0000
Message-ID: <516293.patch.0da76b186587@nixpkgs.nixlore.dev>
In-Reply-To: <516293@nixpkgs.nixlore.dev>
References: <516293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516293/commits/0da76b18658711615668d4041bd39e4c8c6afcdc
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../msgpack-numpy-opentensor/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix

diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
new file mode 100644
index 000000000000..3fc341fbb31c
--- /dev/null
+++ b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  msgpack,
+  numpy,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "msgpack-numpy-opentensor";
+  version = "0.5.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ITIywg4u/VKOyKmIK2Beith8/DW1ffz+/gXTOqqr5XQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    msgpack
+    numpy
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} tests.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Numpy data serialization using msgpack (opentensor fork)";
+    homepage = "https://github.com/opentensor/msgpack-numpy";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8198b154810f..cc35cc09b2f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10326,6 +10326,8 @@ self: super: with self; {
 
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy { };
 
+  msgpack-numpy-opentensor = callPackage ../development/python-modules/msgpack-numpy-opentensor { };
+
   msgraph-core = callPackage ../development/python-modules/msgraph-core { };
 
   msgraph-sdk = callPackage ../development/python-modules/msgraph-sdk { };
