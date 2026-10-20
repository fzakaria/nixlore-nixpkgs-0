From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip: make vendored certifi prefer the system CA bundle
Date: Tue, 20 Oct 2026 19:51:56 +0000
Message-ID: <576525.patch.e3828e61fb5d@nixpkgs.nixlore.dev>
In-Reply-To: <576525@nixpkgs.nixlore.dev>
References: <576525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576525/commits/e3828e61fb5da7bbd91fd306275ab430ee9bef00
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip adds the cacert.pem of its vendored certifi to the trust store next
to the system store. Thus a cacert update alone does not remove a
distrusted root (for example emSign ECC Root CA - G3) from pip.

Append an override to the vendored certifi so that where() and
contents() return NIX_SSL_CERT_FILE, SSL_CERT_FILE or
/etc/ssl/certs/ca-certificates.crt when one exists. The vendored bundle
stays as a fallback. The cpython ensurepip wheel uses the same file.

Assisted-by: Claude Code (claude-opus-5)
---
 .../python/pip-certifi-override.py            | 28 +++++++++++++++++++
 .../python-modules/pip/default.nix            |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/pip-certifi-override.py

diff --git a/pkgs/development/interpreters/python/pip-certifi-override.py b/pkgs/development/interpreters/python/pip-certifi-override.py
new file mode 100644
index 000000000000..ecdc79c5be41
--- /dev/null
+++ b/pkgs/development/interpreters/python/pip-certifi-override.py
@@ -0,0 +1,28 @@
+# appended to pip/_vendor/certifi/core.py; uses its where()
+import os as _nix_os
+
+_nix_vendored_where = where
+
+
+def _nix_system_bundle():
+    for path in (
+        _nix_os.environ.get("NIX_SSL_CERT_FILE"),
+        _nix_os.environ.get("SSL_CERT_FILE"),
+        "/etc/ssl/certs/ca-certificates.crt",
+        "/etc/ssl/cert.pem",
+    ):
+        if path and _nix_os.path.isfile(path):
+            return path
+    return None
+
+
+def where() -> str:
+    return _nix_system_bundle() or _nix_vendored_where()
+
+
+def contents() -> str:
+    path = _nix_system_bundle()
+    if path is None:
+        path = _nix_vendored_where()
+    with open(path, encoding="utf-8") as f:
+        return f.read()
diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index e687a583c162..e6ec9ced8139 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -50,6 +50,10 @@ let
       # Remove vendored Windows PE binaries
       # Note: These are unused but make the package unreproducible.
       find -type f -name '*.exe' -delete
+
+      # pip trusts its vendored certifi next to the system store; make certifi return the system bundle
+      printf '\n\n' >> src/pip/_vendor/certifi/core.py
+      cat ${../../interpreters/python/pip-certifi-override.py} >> src/pip/_vendor/certifi/core.py
     '';
 
     nativeBuildInputs = [
