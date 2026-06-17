From: "TheCodedKid" <samuel.raumin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pyaaf2: init at 1.7.1
Date: Wed, 17 Jun 2026 22:51:52 +0000
Message-ID: <532805.patch.074328c8cf00@nixpkgs.nixlore.dev>
In-Reply-To: <532805@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805/commits/074328c8cf00faa222b749f05e2d0e23197d4ae9
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/pyaaf2/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyaaf2/default.nix

diff --git a/pkgs/development/python-modules/pyaaf2/default.nix b/pkgs/development/python-modules/pyaaf2/default.nix
new file mode 100644
index 000000000000..acbc9f69ef6f
--- /dev/null
+++ b/pkgs/development/python-modules/pyaaf2/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  ffmpeg-headless,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyaaf2";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markreidvfx";
+    repo = "pyaaf2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QCieEWVMvObn3kXbXD6B7DSu+yhRXT7/yZBNwPIMZOE=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "aaf2" ];
+
+  nativeCheckInputs = [
+    ffmpeg-headless
+    unittestCheckHook
+  ];
+
+  unittestFlags = [
+    "-s"
+    "tests"
+  ];
+
+  meta = {
+    description = "Module for reading and writing Advanced Authoring Format (AAF) files";
+    homepage = "https://github.com/markreidvfx/pyaaf2";
+    changelog = "https://github.com/markreidvfx/pyaaf2/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thecodedkid ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43ae58a8945a..96cab5ede9fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14633,6 +14633,8 @@ self: super: with self; {
 
   py7zr = callPackage ../development/python-modules/py7zr { };
 
+  pyaaf2 = callPackage ../development/python-modules/pyaaf2 { };
+
   pyabpoa = toPythonModule (
     pkgs.abpoa.override {
       enablePython = true;
