From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mfusepy: init at 3.0.0
Date: Fri, 07 Nov 2025 07:27:44 +0000
Message-ID: <459393.patch.53998e34acb7@nixpkgs.nixlore.dev>
In-Reply-To: <459393@nixpkgs.nixlore.dev>
References: <459393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459393/commits/53998e34acb745a2448c2b8e48dc4099feaa127c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mfusepy/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mfusepy/default.nix

diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
new file mode 100644
index 000000000000..24635443a81b
--- /dev/null
+++ b/pkgs/development/python-modules/mfusepy/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  stdenvNoCC,
+  pkgs,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "mfusepy";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7dreM+QnusnEVUZM0KfRLWPAMyVexrHg1q2hQ6lFxvI=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [ pkgs.fuse ];
+
+  patchPhase = lib.optionalString (!stdenvNoCC.hostPlatform.isDarwin) ''
+    substituteInPlace mfusepy.py --replace-fail \
+      "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
+  '';
+
+  pythonImportsCheck = [ "mfusepy" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ctypes bindings for the high-level API in libfuse 2 and 3";
+    homepage = "https://pypi.org/project/mfusepy";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "mfusepy";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6621a620c11e..3ae47f1e840f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9377,6 +9377,8 @@ self: super: with self; {
 
   mficlient = callPackage ../development/python-modules/mficlient { };
 
+  mfusepy = callPackage ../development/python-modules/mfusepy { };
+
   mhcflurry = callPackage ../development/python-modules/mhcflurry { };
 
   mhcgnomes = callPackage ../development/python-modules/mhcgnomes { };
