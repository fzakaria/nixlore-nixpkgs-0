From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pvl: init at 1.3.2
Date: Sun, 04 Oct 2026 17:25:35 +0000
Message-ID: <570224.patch.7f530a6d5396@nixpkgs.nixlore.dev>
In-Reply-To: <570224@nixpkgs.nixlore.dev>
References: <570224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570224/commits/7f530a6d539663083c16c50a83728383853e087e
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pvl/default.nix            | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pvl/default.nix

diff --git a/pkgs/development/python-modules/pvl/default.nix b/pkgs/development/python-modules/pvl/default.nix
new file mode 100644
index 000000000000..cec5bc2b8d40
--- /dev/null
+++ b/pkgs/development/python-modules/pvl/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  astropy,
+  pint,
+  python-dateutil,
+  pytestCheckHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pvl";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "planetarypy";
+    repo = "pvl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YQwuvwObPSyTimKR0VnksFXjBFzI0pof+Ug/X1VQrRc=";
+  };
+
+  build-system = [ setuptools ];
+
+  # The `multidict` extra is left out: the experimental PVLMultiDict built on
+  # it is broken with multidict >= 6.4.4.
+  # https://github.com/planetarypy/pvl/issues/111
+  optional-dependencies = {
+    dateutil = [ python-dateutil ];
+    quantities = [
+      astropy
+      pint
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  # pvl.new requires the multidict extra, see above.
+  disabledTestPaths = [ "tests/test_new.py" ];
+
+  disabledTests = [
+    # fetch a label over the network
+    "test_loadu"
+    "test_loadu_args"
+  ];
+
+  pythonImportsCheck = [ "pvl" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python implementation of the Parameter Value Language (PVL) used in PDS3 and ISIS labels";
+    homepage = "https://github.com/planetarypy/pvl";
+    changelog = "https://github.com/planetarypy/pvl/blob/${finalAttrs.src.tag}/HISTORY.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    mainProgram = "pvl_validate";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5eec94d87099..d874e4a4c1b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14265,6 +14265,8 @@ self: super: with self; {
 
   pvextractor = callPackage ../development/python-modules/pvextractor { };
 
+  pvl = callPackage ../development/python-modules/pvl { };
+
   pvlib = callPackage ../development/python-modules/pvlib { };
 
   pvo = callPackage ../development/python-modules/pvo { };
