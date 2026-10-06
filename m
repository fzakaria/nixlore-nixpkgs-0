From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.pyamdgpuinfo: init at 2.1.8
Date: Tue, 06 Oct 2026 03:41:31 +0000
Message-ID: <570735.patch.04c4ba5ce64f@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/04c4ba5ce64fe9dadac7879e588a9025508261a6
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyamdgpuinfo/default.nix   | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyamdgpuinfo/default.nix

diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
new file mode 100644
index 000000000000..de04f28a9ede
--- /dev/null
+++ b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  cython,
+  setuptools,
+  wheel,
+
+  # buildInputs
+  libdrm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyamdgpuinfo";
+  version = "2.1.8";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-44mYHwC/Qv3kEjOViiHGKIhTpGx9/nsGKyq+BUz7HXs=";
+  };
+
+  # The Cython extension is compiled against libdrm's amdgpu headers, which upstream looks for at the
+  # Debian/Arch location.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'include_dirs=["/usr/include/libdrm"]' 'include_dirs=["${libdrm.dev}/include/libdrm"]'
+  '';
+
+  build-system = [
+    cython
+    setuptools
+    wheel
+  ];
+
+  buildInputs = [ libdrm ];
+
+  # Upstream ships no test suite, and reading GPU stats needs an AMD card anyway.
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyamdgpuinfo" ];
+
+  meta = {
+    description = "AMD GPU stats";
+    homepage = "https://github.com/mark9064/pyamdgpuinfo";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ giggio ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7949a44d609..cf75a1d0119a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14780,6 +14780,8 @@ self: super: with self; {
 
   pyalsaaudio = callPackage ../development/python-modules/pyalsaaudio { };
 
+  pyamdgpuinfo = callPackage ../development/python-modules/pyamdgpuinfo { };
+
   pyamg = callPackage ../development/python-modules/pyamg { };
 
   pyaml = callPackage ../development/python-modules/pyaml { };
