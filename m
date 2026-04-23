From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python314Packages.samplerate-ledfx: init at 0.2.6
Date: Thu, 23 Apr 2026 01:18:59 +0000
Message-ID: <512613.patch.1d08d405a0a6@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613/commits/1d08d405a0a6dedce89d4e1f6732eb726bccfeee
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../samplerate-ledfx/default.nix              | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/samplerate-ledfx/default.nix

diff --git a/pkgs/development/python-modules/samplerate-ledfx/default.nix b/pkgs/development/python-modules/samplerate-ledfx/default.nix
new file mode 100644
index 000000000000..cd95073ca359
--- /dev/null
+++ b/pkgs/development/python-modules/samplerate-ledfx/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  libsamplerate,
+  numpy,
+  pybind11,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonAtLeast,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "samplerate-ledfx";
+  version = "0.2.6";
+  pyproject = true;
+
+  disabled = pythonAtLeast "3.14";
+
+  src = fetchFromGitHub {
+    owner = "LedFx";
+    repo = "python-samplerate-ledfx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SLmaWSq/Ou23BfdWKlzE9gIfORgF9skUVEw1Tzpd5b4=";
+  };
+
+  # unvendor pybind11, libsamplerate
+  postPatch = ''
+    rm -r external
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_subdirectory(external)" "find_package(pybind11 REQUIRED)"
+  '';
+
+  build-system = [
+    cmake
+    pybind11
+    setuptools
+    setuptools-scm
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [ libsamplerate ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "samplerate" ];
+
+  meta = {
+    description = "Bindings for libsamplerate based on CFFI and NumPy";
+    homepage = "https://github.com/LedFx/python-samplerate-ledfx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a12878ebcf6..215bfb2f5329 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17316,6 +17316,10 @@ self: super: with self; {
 
   samplerate = callPackage ../development/python-modules/samplerate { inherit (pkgs) libsamplerate; };
 
+  samplerate-ledfx = callPackage ../development/python-modules/samplerate-ledfx {
+    inherit (pkgs) libsamplerate;
+  };
+
   samsungctl = callPackage ../development/python-modules/samsungctl { };
 
   samsungtvws = callPackage ../development/python-modules/samsungtvws { };
