From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.plover-python-dictionary: init at 1.2.1
Date: Thu, 07 May 2026 08:29:45 +0000
Message-ID: <517588.patch.6174a6280b75@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588/commits/6174a6280b758cdcf0def35d149c7dfa997e749d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plover-python-dictionary/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-python-dictionary/default.nix

diff --git a/pkgs/development/python-modules/plover-python-dictionary/default.nix b/pkgs/development/python-modules/plover-python-dictionary/default.nix
new file mode 100644
index 000000000000..e453c61273ef
--- /dev/null
+++ b/pkgs/development/python-modules/plover-python-dictionary/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  pytestCheckHook,
+  plover,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "plover-python-dictionary";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opensteno";
+    repo = "plover_python_dictionary";
+    tag = finalAttrs.version;
+    hash = "sha256-4li8WjriJdeLbu+JANuVOb9ejBGusHBm+AaLxyy91A0=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    plover
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "plover_python_dictionary"
+  ];
+
+  meta = {
+    description = "Python dictionaries support for Plover";
+    homepage = "https://github.com/opensteno/plover_python_dictionary";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      pandapip1
+      ShamrockLee
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6a4203f611b..32dfd8d1d5c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12674,6 +12674,8 @@ self: super: with self; {
 
   plover-modal-dictionary = callPackage ../development/python-modules/plover-modal-dictionary { };
 
+  plover-python-dictionary = callPackage ../development/python-modules/plover-python-dictionary { };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   plover_4 = callPackage ../development/python-modules/plover/4.nix {
