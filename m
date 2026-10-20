From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpython: make bundled pip prefer the system CA bundle
Date: Tue, 20 Oct 2026 19:51:54 +0000
Message-ID: <576524.patch.7604e13189e1@nixpkgs.nixlore.dev>
In-Reply-To: <576524@nixpkgs.nixlore.dev>
References: <576524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576524/commits/7604e13189e1a657082d582989fc1fa8548be323
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip vendors certifi and adds its cacert.pem to the trust store next to
the system store. Every venv made with `python -m venv` gets this pip
from ensurepip. Thus a cacert update alone does not remove a distrusted
root (for example emSign ECC Root CA - G3) from pip in a venv.

Rewrite the bundled pip wheel so that its vendored certifi returns
NIX_SSL_CERT_FILE, SSL_CERT_FILE or /etc/ssl/certs/ca-certificates.crt
when one exists. The vendored bundle stays as a fallback.

The override lives in pkgs/development/interpreters/python/pip-certifi-override.py,
so that python3Packages.pip can append the same code to its vendored certifi.

Assisted-by: Claude Code (claude-opus-5)
---
 .../interpreters/python/cpython/default.nix   |  4 ++
 .../python/cpython/ensurepip-certifi.py       | 49 +++++++++++++++++++
 .../python/pip-certifi-override.py            | 28 +++++++++++
 3 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/cpython/ensurepip-certifi.py
 create mode 100644 pkgs/development/interpreters/python/pip-certifi-override.py

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..35840eb4bd68 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -706,6 +706,10 @@ stdenv.mkDerivation (finalAttrs: {
       # Include a sitecustomize.py file
       cp ${../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
     ''
+    + optionalString withOpenssl ''
+      find $out/lib/${libPrefix}/ensurepip -name 'pip-*.whl' \
+        -exec ${pythonOnBuildForHostInterpreter} ${./ensurepip-certifi.py} ${../pip-certifi-override.py} {} +
+    ''
     + optionalString stripBytecode ''
       # Determinism: deterministic bytecode
       # First we delete all old bytecode.
diff --git a/pkgs/development/interpreters/python/cpython/ensurepip-certifi.py b/pkgs/development/interpreters/python/cpython/ensurepip-certifi.py
new file mode 100644
index 000000000000..13c19ed4a216
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/ensurepip-certifi.py
@@ -0,0 +1,49 @@
+"""Append ../pip-certifi-override.py to the vendored certifi in pip wheels.
+
+The wheel is rewritten in place, keeping entry order and timestamps.
+Usage: ensurepip-certifi.py OVERRIDE WHEEL...
+"""
+
+import base64
+import hashlib
+import sys
+import zipfile
+
+CORE = "pip/_vendor/certifi/core.py"
+
+
+def record_hash(data):
+    digest = hashlib.sha256(data).digest()
+    return "sha256=" + base64.urlsafe_b64encode(digest).rstrip(b"=").decode()
+
+
+def patch(wheel, override):
+    with zipfile.ZipFile(wheel) as zin:
+        infos = zin.infolist()
+        names = [i.filename for i in infos]
+        if CORE not in names:
+            return
+        data = {i.filename: zin.read(i) for i in infos}
+
+    data[CORE] += b"\n\n" + override
+
+    record = next(n for n in names if n.endswith(".dist-info/RECORD"))
+    lines = []
+    for line in data[record].decode().splitlines():
+        path = line.split(",", 1)[0]
+        if path == CORE:
+            line = "%s,%s,%d" % (CORE, record_hash(data[CORE]), len(data[CORE]))
+        lines.append(line)
+    data[record] = ("\n".join(lines) + "\n").encode()
+
+    with zipfile.ZipFile(wheel, "w") as zout:
+        for info in infos:
+            zout.writestr(info, data[info.filename])
+    print("patched", wheel)
+
+
+with open(sys.argv[1], "rb") as f:
+    override = f.read()
+
+for wheel in sys.argv[2:]:
+    patch(wheel, override)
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
