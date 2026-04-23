From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pymcurl: init at 8.19.0.1
Date: Thu, 23 Apr 2026 12:36:29 +0000
Message-ID: <512760.patch.876c584d2012@nixpkgs.nixlore.dev>
In-Reply-To: <512760@nixpkgs.nixlore.dev>
References: <512760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512760/commits/876c584d20124eb7786348e31f40fdcdcf8348bc
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymcurl/0001-patch-out-jbb.patch          | 98 +++++++++++++++++++
 .../python-modules/pymcurl/default.nix        | 82 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 182 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymcurl/0001-patch-out-jbb.patch
 create mode 100644 pkgs/development/python-modules/pymcurl/default.nix

diff --git a/pkgs/development/python-modules/pymcurl/0001-patch-out-jbb.patch b/pkgs/development/python-modules/pymcurl/0001-patch-out-jbb.patch
new file mode 100644
index 000000000000..ec199b1012e7
--- /dev/null
+++ b/pkgs/development/python-modules/pymcurl/0001-patch-out-jbb.patch
@@ -0,0 +1,98 @@
+From 1030b333d2a2036de2907a84fbfb9196fd620fa3 Mon Sep 17 00:00:00 2001
+From: Lucas Ransan <lucas@ransan.fr>
+Date: Wed, 22 Apr 2026 17:36:27 +0200
+Subject: [PATCH] patch-out jbb
+
+---
+ mcurl/gen.py   | 42 ++++--------------------------------------
+ pyproject.toml |  2 +-
+ 2 files changed, 5 insertions(+), 39 deletions(-)
+
+diff --git a/mcurl/gen.py b/mcurl/gen.py
+index 6812491..4c857f2 100644
+--- a/mcurl/gen.py
++++ b/mcurl/gen.py
+@@ -7,7 +7,6 @@ import sys
+ import tempfile
+ 
+ import cffi
+-import jbb
+ 
+ # Platform specific additions
+ if sys.platform == "linux":
+@@ -25,7 +24,7 @@ typedef long time_t;
+ typedef struct {
+     long %s int fds_bits[%d];
+ } fd_set;
+-""" % ("unsigned" if jbb.get_libc() == "musl" else "", 16 if sys.maxsize > 2**32 else 32)
++""" % ("", 16 if sys.maxsize > 2**32 else 32)
+ 
+     HEADER = """
+ #include <sys/socket.h>
+@@ -350,48 +349,15 @@ def cffi_prep(cdef, inc, libs):
+ 
+ def source_prep():
+     # Download libcurl from JBB for Linux and Windows
+-    key = jbb.get_key()
++    key = "x86_64-linux-glibc";
+     outdir = os.path.join(os.environ.get("TMP", tempfile.gettempdir()), "mcurl", key)
+     version = get_libcurl_version()
+-    libs = []
+-    if sys.platform != "darwin":
+-        libs.extend(jbb.jbb(f"LibCURL-v{version}", outdir=outdir, project="genotrance", quiet=False))
+-
+-        # On Windows, jbb returns bin/ dirs but mingw32 linker needs lib/ dirs
+-        # for import libraries (.dll.a / .a). Add lib/ equivalents.
+-        if sys.platform == "win32":
+-            lib_dirs = []
+-            for d in libs:
+-                lib_dirs.append(d)
+-                lib_dir = d.replace(os.sep + "bin", os.sep + "lib")
+-                if lib_dir != d and os.path.isdir(lib_dir):
+-                    lib_dirs.append(lib_dir)
+-            libs = lib_dirs
+-
+-        # Header file location
+-        curlh = f"{outdir}{os.sep}LibCURL{os.sep}include{os.sep}curl{os.sep}curl.h"
+-    else:
+-        prefix = subprocess.check_output("brew --prefix", shell=True, text=True).strip()
+-        deps = ["curl"] + subprocess.check_output("brew deps -n --installed curl", shell=True, text=True).splitlines()
+-        for dep in deps:
+-            if dep == "ca-certificates":
+-                continue
+-            libs.append(prefix + "/opt/" + dep + "/lib")
+-
+-        curlh = prefix + "/opt/curl/include/curl/curl.h"
++    libs = ["@curl-libdir@"]
++    curlh = "@curl-header@";
+ 
+     # Include directory
+     inc = os.path.dirname(curlh)
+ 
+-    # Download CAcerts
+-    pemdst = "mcurl/cacert.pem"
+-    jbb.jbb("mozillaCACerts", outdir=outdir, quiet=False)
+-    pemsrc = glob.glob(f"{outdir}/**/cacert.pem", recursive=True)[0]
+-    try:
+-        shutil.copy(pemsrc, pemdst)
+-    except shutil.SameFileError:
+-        pass
+-
+     # Preprocess and clean code
+     cdef = get_preprocessor(curlh, recurse=True)
+ 
+diff --git a/pyproject.toml b/pyproject.toml
+index 5a94ec4..141dcde 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,6 +1,6 @@
+ [build-system]
+ build-backend = "setuptools.build_meta"
+-requires = ["cffi", "jbb", "setuptools"]
++requires = ["cffi", "setuptools"]
+ 
+ [project]
+ name = "pymcurl"
+-- 
+2.43.0
+
diff --git a/pkgs/development/python-modules/pymcurl/default.nix b/pkgs/development/python-modules/pymcurl/default.nix
new file mode 100644
index 000000000000..bff8e2c23576
--- /dev/null
+++ b/pkgs/development/python-modules/pymcurl/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  cffi,
+  curl,
+
+  pytestCheckHook,
+  pytest-httpbin,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pymcurl";
+  version = "8.19.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "genotrance";
+    repo = "mcurl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CryRcVAqax+QV/aK9nld14ZSqVq2vngck8z6vJa3Zlg=";
+  };
+
+  # jbb tries to fetch libcurl from binarybuilder.org;
+  # patch it out.
+  patches = [
+    ./0001-patch-out-jbb.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace mcurl/gen.py \
+      --replace-warn @curl-libdir@ "${curl}/lib" \
+      --replace-warn @curl-header@ "${curl.dev}/include/curl/curl.h"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    curl
+    curl.dev
+    stdenv
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-httpbin
+  ];
+
+  disabledTests = [
+    # pymcurl expects to be in sync with libcurl version
+    "test_libcurl_version_matches_pyproject"
+
+    # pymcurl expects curl to be built with NTLM support
+    "test_check_deps"
+  ];
+
+  pythonImportCheck = [
+    "mcurl"
+  ];
+
+  meta = {
+    description = "Manage outbound HTTP connections using Curl & CurlMulti";
+    longDescription = ''
+      Python wrapper for libcurl with a high-level API for the easy
+      and multi interfaces. Originally created for the Px proxy
+      server.
+    '';
+    homepage = "https://github.com/genotrance/mcurl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luc65r ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce82af5e3179..1b2490a2b9c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14441,6 +14441,8 @@ self: super: with self; {
 
   pymcuprog = callPackage ../development/python-modules/pymcuprog { };
 
+  pymcurl = callPackage ../development/python-modules/pymcurl { };
+
   pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
 
   pymdstat = callPackage ../development/python-modules/pymdstat { };
