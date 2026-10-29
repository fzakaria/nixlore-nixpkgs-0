From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.certifi: Add more fallback paths
Date: Thu, 29 Oct 2026 23:24:46 +0000
Message-ID: <580722.patch.5576602e918d@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/5576602e918d61368af84110686deebd866c8ccb
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_SSL_CERT_FILE is not always set, add more fallbacks in this case
---
 .../python-modules/certifi/env.patch          | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/env.patch b/pkgs/development/python-modules/certifi/env.patch
index 2577cba63c72..25ce632be9c6 100644
--- a/pkgs/development/python-modules/certifi/env.patch
+++ b/pkgs/development/python-modules/certifi/env.patch
@@ -10,17 +10,24 @@ index 1c9661c..d904382 100644
  import sys
  import atexit
  
-@@ -11,12 +12,21 @@ def exit_cacert_ctx() -> None:
+@@ -11,12 +12,28 @@ def exit_cacert_ctx() -> None:
      _CACERT_CTX.__exit__(None, None, None)  # type: ignore[union-attr]
  
  
 +def get_cacert_path_from_environ():
-+    path = os.environ.get("NIX_SSL_CERT_FILE", None)
++    paths = [
++        os.environ.get("NIX_SSL_CERT_FILE"),
++        os.environ.get("SSL_CERT_FILE"),
++        "/etc/ssl/certs/ca-certificates.crt",
++        "/etc/ssl/cert.pem",
++    ]
 +
-+    if path == "/no-cert-file.crt":
-+        return None
-+
-+    return path
++    for path in paths:
++        if path == "/no-cert-file.crt":
++            return None
++        if path is not None and os.path.isfile(path):
++            return path
++    return None
 +
 +
  if sys.version_info >= (3, 11):
@@ -33,7 +40,7 @@ index 1c9661c..d904382 100644
  
      def where() -> str:
          # This is slightly terrible, but we want to delay extracting the file
-@@ -44,6 +54,8 @@ if sys.version_info >= (3, 11):
+@@ -44,6 +61,8 @@ if sys.version_info >= (3, 11):
          return _CACERT_PATH
  
      def contents() -> str:
@@ -42,7 +49,7 @@ index 1c9661c..d904382 100644
          return files("certifi").joinpath("cacert.pem").read_text(encoding="ascii")
  
  else:
-@@ -51,7 +63,7 @@ else:
+@@ -51,7 +70,7 @@ else:
      from importlib.resources import path as get_path, read_text
  
      _CACERT_CTX = None
@@ -51,7 +58,7 @@ index 1c9661c..d904382 100644
  
      def where() -> str:
          # This is slightly terrible, but we want to delay extracting the
-@@ -80,4 +92,6 @@ else:
+@@ -80,4 +99,6 @@ else:
          return _CACERT_PATH
  
      def contents() -> str:
