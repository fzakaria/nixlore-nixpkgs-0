From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.certifi: use system certificate bundle
Date: Mon, 16 Nov 2026 21:11:15 +0000
Message-ID: <589174.patch.bf6ce635a86d@nixpkgs.nixlore.dev>
In-Reply-To: <589174@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174/commits/bf6ce635a86d626c724abe69c387396a2b1ec2e3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certifi.where() function now uses the $NIX_SSL_CERT_FILE environment
variable, falling back to a list of common system locations. This
removes cacert from the runtime closure of the package.
---
 .../python-modules/certifi/core.py            | 35 +++++++++++
 .../python-modules/certifi/default.nix        | 17 ++----
 .../python-modules/certifi/env.patch          | 61 -------------------
 3 files changed, 40 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/development/python-modules/certifi/core.py
 delete mode 100644 pkgs/development/python-modules/certifi/env.patch

diff --git a/pkgs/development/python-modules/certifi/core.py b/pkgs/development/python-modules/certifi/core.py
new file mode 100644
index 000000000000..cd60b6733abd
--- /dev/null
+++ b/pkgs/development/python-modules/certifi/core.py
@@ -0,0 +1,35 @@
+"""
+certifi.core
+~~~~~~~~~~~~
+
+Returns the CA bundle named by NIX_SSL_CERT_FILE, or the system CA bundle.
+"""
+
+import functools
+import os
+
+_SYSTEM_CA_BUNDLES = (
+    "/etc/ssl/certs/ca-certificates.crt",
+    "/etc/ssl/ca-bundle.pem",
+    "/etc/ssl/certs/ca-bundle.crt",
+    "/etc/pki/tls/certs/ca-bundle.crt",
+    "/etc/ssl/cert.pem",
+)
+
+@functools.cache
+def _system_ca_bundle() -> str:
+    for path in _SYSTEM_CA_BUNDLES:
+        if os.path.exists(path):
+            return path
+    return _SYSTEM_CA_BUNDLES[0]
+
+def where() -> str:
+    path = os.environ.get("NIX_SSL_CERT_FILE")
+    if path and path != "/no-cert-file.crt":
+        return path
+    return _system_ca_bundle()
+
+
+def contents() -> str:
+    with open(where(), encoding="utf-8") as data:
+        return data.read()
diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
index a93ef93b0dee..047773ccc54d 100644
--- a/pkgs/development/python-modules/certifi/default.nix
+++ b/pkgs/development/python-modules/certifi/default.nix
@@ -19,26 +19,19 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-uESJgC07To+bUePmwi180SCtAzAZkmEn1UolTWpB4X0=";
   };
 
-  patches = [
-    # Add support for NIX_SSL_CERT_FILE
-    ./env.patch
-  ];
-
+  # Use NIX_SSL_CERT_FILE or the system CA bundle
   postPatch = ''
-    # Use our system-wide ca-bundle instead of the bundled one
-    rm -v "certifi/cacert.pem"
-    ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "certifi/cacert.pem"
+    rm -v certifi/{core.py,cacert.pem}
+    cp "${./core.py}" "certifi/core.py"
   '';
 
   nativeBuildInputs = [ setuptools ];
 
-  propagatedNativeBuildInputs = [
-    # propagate cacerts setup-hook to set up `NIX_SSL_CERT_FILE`
+  nativeCheckInputs = [
     cacert
+    pytestCheckHook
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "certifi" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/certifi/env.patch b/pkgs/development/python-modules/certifi/env.patch
deleted file mode 100644
index 2577cba63c72..000000000000
--- a/pkgs/development/python-modules/certifi/env.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/certifi/core.py b/certifi/core.py
-index 1c9661c..d904382 100644
---- a/certifi/core.py
-+++ b/certifi/core.py
-@@ -4,6 +4,7 @@ certifi.py
- 
- This module returns the installation location of cacert.pem or its contents.
- """
-+import os
- import sys
- import atexit
- 
-@@ -11,12 +12,21 @@ def exit_cacert_ctx() -> None:
-     _CACERT_CTX.__exit__(None, None, None)  # type: ignore[union-attr]
- 
- 
-+def get_cacert_path_from_environ():
-+    path = os.environ.get("NIX_SSL_CERT_FILE", None)
-+
-+    if path == "/no-cert-file.crt":
-+        return None
-+
-+    return path
-+
-+
- if sys.version_info >= (3, 11):
- 
-     from importlib.resources import as_file, files
- 
-     _CACERT_CTX = None
--    _CACERT_PATH = None
-+    _CACERT_PATH = get_cacert_path_from_environ()
- 
-     def where() -> str:
-         # This is slightly terrible, but we want to delay extracting the file
-@@ -44,6 +54,8 @@ if sys.version_info >= (3, 11):
-         return _CACERT_PATH
- 
-     def contents() -> str:
-+        if _CACERT_PATH is not None:
-+            return open(_CACERT_PATH, encoding="utf-8").read()
-         return files("certifi").joinpath("cacert.pem").read_text(encoding="ascii")
- 
- else:
-@@ -51,7 +63,7 @@ else:
-     from importlib.resources import path as get_path, read_text
- 
-     _CACERT_CTX = None
--    _CACERT_PATH = None
-+    _CACERT_PATH = get_cacert_path_from_environ()
- 
-     def where() -> str:
-         # This is slightly terrible, but we want to delay extracting the
-@@ -80,4 +92,6 @@ else:
-         return _CACERT_PATH
- 
-     def contents() -> str:
--        return read_text("certifi", "cacert.pem", encoding="ascii")
-+        if _CACERT_PATH is not None:
-+            return open(_CACERT_PATH, encoding="utf-8").read()
-+        return read_text("certifi", "cacert.pem", encoding="utf-8")
