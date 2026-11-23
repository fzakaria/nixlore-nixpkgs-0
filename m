From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certifi: read SSL_CERT_FILE after NIX_SSL_CERT_FILE
Date: Mon, 23 Nov 2026 19:12:53 +0000
Message-ID: <592222.patch.f2ed934076ef@nixpkgs.nixlore.dev>
In-Reply-To: <592222@nixpkgs.nixlore.dev>
References: <592222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592222/commits/f2ed934076efcfddc515d37303415766ae05f429
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 .../python-modules/certifi/env.patch          | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/env.patch b/pkgs/development/python-modules/certifi/env.patch
index 2577cba63c72..25bb8bd44f71 100644
--- a/pkgs/development/python-modules/certifi/env.patch
+++ b/pkgs/development/python-modules/certifi/env.patch
@@ -10,17 +10,16 @@ index 1c9661c..d904382 100644
  import sys
  import atexit
  
-@@ -11,12 +12,21 @@ def exit_cacert_ctx() -> None:
+@@ -11,12 +12,20 @@ def exit_cacert_ctx() -> None:
      _CACERT_CTX.__exit__(None, None, None)  # type: ignore[union-attr]
- 
- 
+
+
 +def get_cacert_path_from_environ():
-+    path = os.environ.get("NIX_SSL_CERT_FILE", None)
-+
-+    if path == "/no-cert-file.crt":
-+        return None
-+
-+    return path
++    for name in ("NIX_SSL_CERT_FILE", "SSL_CERT_FILE"):
++        path = os.environ.get(name)
++        if path and path != "/no-cert-file.crt":
++            return path
++    return None
 +
 +
  if sys.version_info >= (3, 11):
@@ -33,7 +32,7 @@ index 1c9661c..d904382 100644
  
      def where() -> str:
          # This is slightly terrible, but we want to delay extracting the file
-@@ -44,6 +54,8 @@ if sys.version_info >= (3, 11):
+@@ -44,6 +53,8 @@ if sys.version_info >= (3, 11):
          return _CACERT_PATH
  
      def contents() -> str:
@@ -42,7 +41,7 @@ index 1c9661c..d904382 100644
          return files("certifi").joinpath("cacert.pem").read_text(encoding="ascii")
  
  else:
-@@ -51,7 +63,7 @@ else:
+@@ -51,7 +62,7 @@ else:
      from importlib.resources import path as get_path, read_text
  
      _CACERT_CTX = None
@@ -51,7 +50,7 @@ index 1c9661c..d904382 100644
  
      def where() -> str:
          # This is slightly terrible, but we want to delay extracting the
-@@ -80,4 +92,6 @@ else:
+@@ -80,4 +91,6 @@ else:
          return _CACERT_PATH
  
      def contents() -> str:
