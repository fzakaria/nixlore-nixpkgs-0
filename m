From: "VojtechStep" <vojtechstepancik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jack-client: init at 0.5.5
Date: Sun, 15 Mar 2026 14:03:52 +0000
Message-ID: <500079.patch.59251baac052@nixpkgs.nixlore.dev>
In-Reply-To: <500079@nixpkgs.nixlore.dev>
References: <500079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500079/commits/59251baac052ac61fbaf675bc987316dd4c3e59d
X-GitHub-Login: VojtechStep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jack-client/default.nix    | 50 +++++++++++++++++++
 .../jack-client/hardcode-jack.patch           | 26 ++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/jack-client/default.nix
 create mode 100644 pkgs/development/python-modules/jack-client/hardcode-jack.patch

diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
new file mode 100644
index 000000000000..06a6b18b2812
--- /dev/null
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+  stdenv,
+
+  libjack2,
+
+  cffi,
+  setuptools,
+  setuptools-scm,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "jack-client";
+  version = "0.5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spatialaudio";
+    repo = "jackclient-python";
+    tag = finalAttrs.version;
+    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
+  };
+
+  patches = [
+    (replaceVars ./hardcode-jack.patch {
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+      libenv = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+      jack = libjack2.outPath;
+    })
+  ];
+
+  pythonImportsCheck = [ "jack" ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    cffi
+  ];
+
+  dependencies = [ cffi ];
+
+  meta = {
+    description = "JACK Audio Connection Kit (JACK) Client for Python";
+    homepage = "https://github.com/spatialaudio/jackclient-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vojtechstep ];
+  };
+})
diff --git a/pkgs/development/python-modules/jack-client/hardcode-jack.patch b/pkgs/development/python-modules/jack-client/hardcode-jack.patch
new file mode 100644
index 000000000000..96c160e0d005
--- /dev/null
+++ b/pkgs/development/python-modules/jack-client/hardcode-jack.patch
@@ -0,0 +1,26 @@
+diff --git a/src/jack.py b/src/jack.py
+index e309214..d12f30e 100644
+--- a/src/jack.py
++++ b/src/jack.py
+@@ -38,7 +38,20 @@ if _platform.system() == 'Windows':
+     else:
+         _libname = _find_library('libjack')
+ else:
+-    _libname = _find_library('jack')
++    # Ideally we would just stick the default after the current LD_LIBRARY_PATH
++    # and let dlopen find the implementation, but the dynamic loader won't
++    # respect any changes after starting the process.
++    # Instead we resolve the library manually to its absolute path.
++    import os
++    _relativepath = '/libjack@ext@'
++    _libname = '@jack@/lib' + _relativepath
++    libpath = os.environ.get('@libenv@')
++    if libpath:
++        for d in libpath.split(':'):
++            candidate = d + _relativepath
++            if os.path.isfile(candidate):
++                _libname = candidate
++                break
+ 
+ if _libname is None:
+     if _platform.system() == 'Darwin' and _platform.machine() == 'arm64':
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe4512be9f7e..409d80e54284 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8322,6 +8322,8 @@ self: super: with self; {
 
   j2lint = callPackage ../development/python-modules/j2lint { };
 
+  jack-client = callPackage ../development/python-modules/jack-client { };
+
   jaconv = callPackage ../development/python-modules/jaconv { };
 
   jalali-core = callPackage ../development/python-modules/jalali-core { };
