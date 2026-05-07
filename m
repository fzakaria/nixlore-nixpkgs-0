From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.msgpack-numpy-opentensor: init at 0.5.0
Date: Thu, 07 May 2026 00:53:38 +0000
Message-ID: <517497.patch.13f7768d7ac4@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497/commits/13f7768d7ac475df0c49f42621a433b6b5b359d9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../msgpack-numpy-opentensor/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix

diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
new file mode 100644
index 000000000000..574239460dd2
--- /dev/null
+++ b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
@@ -0,0 +1,48 @@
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
+  # The GitHub repo does not tag the same releases as PyPi, so we use PyPi directly instead.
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
+    changelog = "https://pypi.org/project/msgpack-numpy-opentensor/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1433b007ea56..3f6141f41550 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10617,6 +10617,8 @@ self: super: with self; {
 
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy { };
 
+  msgpack-numpy-opentensor = callPackage ../development/python-modules/msgpack-numpy-opentensor { };
+
   msgraph-core = callPackage ../development/python-modules/msgraph-core { };
 
   msgraph-sdk = callPackage ../development/python-modules/msgraph-sdk { };
