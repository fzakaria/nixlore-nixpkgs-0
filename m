From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.quickjs-ng: init at 0.13.0.1
Date: Thu, 23 Apr 2026 12:36:30 +0000
Message-ID: <512760.patch.3071f501404e@nixpkgs.nixlore.dev>
In-Reply-To: <512760@nixpkgs.nixlore.dev>
References: <512760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512760/commits/3071f501404e3cecbce209b4e0218c291a425096
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/quickjs-ng/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/quickjs-ng/default.nix

diff --git a/pkgs/development/python-modules/quickjs-ng/default.nix b/pkgs/development/python-modules/quickjs-ng/default.nix
new file mode 100644
index 000000000000..ba2c451158ae
--- /dev/null
+++ b/pkgs/development/python-modules/quickjs-ng/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "quickjs-ng";
+  version = "0.13.0.1";
+  pyproject = true;
+
+  # Pypi version broken, missing upstream-quickjs files
+  src = fetchFromGitHub {
+    owner = "genotrance";
+    repo = "quickjs-ng";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-PdPQRnU+v+wdzhSL3JBuuEW8ihEMnKZJYzPQs5cHyS8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    stdenv
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "quickjs"
+  ];
+
+  meta = {
+    description = "Thin Python wrapper of quickjs-ng";
+    longDescription = ''
+      Python wrapper around [quickjs-ng](https://github.com/quickjs-ng/quickjs),
+      the actively maintained fork of the
+      [QuickJS](https://bellard.org/quickjs/) JavaScript engine.
+
+      Drop-in replacement for the archived
+      [quickjs](https://github.com/PetterS/quickjs) package —
+      `import quickjs` works unchanged.
+    '';
+    homepage = "https://github.com/genotrance/quickjs-ng";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luc65r ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b2490a2b9c6..3d49281a2de2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16685,6 +16685,8 @@ self: super: with self; {
 
   quickjs = callPackage ../development/python-modules/quickjs { };
 
+  quickjs-ng = callPackage ../development/python-modules/quickjs-ng { };
+
   quil = callPackage ../development/python-modules/quil { };
 
   quixote = callPackage ../development/python-modules/quixote { };
