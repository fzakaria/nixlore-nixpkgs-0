From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Tue, 20 Oct 2026 22:24:29 +0000
Message-ID: <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
In-Reply-To: <576573@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573/commits/933c14f9cb7d9850582ba11b204bfeede9ed1fcb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtualenv ships a pip wheel in virtualenv/seed/wheels/embed and
installs it into every venv it makes. That pip adds the cacert.pem of
its vendored certifi to the trust store next to the system store. Thus
a cacert update alone does not remove a distrusted root (for example
emSign ECC Root CA - G3) from pip in such a venv.

Rewrite the embedded pip wheel with the same script and override as the
cpython ensurepip wheel. The vendored certifi then returns
NIX_SSL_CERT_FILE, SSL_CERT_FILE or /etc/ssl/certs/ca-certificates.crt
when one exists. The vendored bundle stays as a fallback.

The two shared files are byte-identical to the ones from the cpython
and python3Packages.pip changes, so the branches merge cleanly.

Part of #576542.

Assisted-by: Claude Code (claude-opus-5)
---
 .../python/cpython/ensurepip-certifi.py       | 49 +++++++++++++++++++
 .../python/pip-certifi-override.py            | 28 +++++++++++
 .../python-modules/virtualenv/default.nix     | 13 +++++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/cpython/ensurepip-certifi.py
 create mode 100644 pkgs/development/interpreters/python/pip-certifi-override.py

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
diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index fb5d18fd3b94..f459dcce536a 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -12,6 +12,7 @@
   pytest-freezer,
   pytest-mock,
   pytestCheckHook,
+  python,
   python-discovery,
   time-machine,
 }:
@@ -28,6 +29,18 @@ buildPythonPackage rec {
     hash = "sha256-8LOmA1Mhfqbl3hsGZa8tQutjfjEVeDlpOKyVut5rDVI=";
   };
 
+  # Make the pip seeded into each venv prefer the system CA bundle over its vendored certifi.
+  # virtualenv checks each bundled wheel against BUNDLE_SHA256, so update the hash too.
+  postPatch = ''
+    for whl in src/virtualenv/seed/wheels/embed/pip-*.whl; do
+      old=$(sha256sum "$whl" | cut -d' ' -f1)
+      ${python.pythonOnBuildForHost.interpreter} ${../../interpreters/python/cpython/ensurepip-certifi.py} \
+        ${../../interpreters/python/pip-certifi-override.py} "$whl"
+      substituteInPlace src/virtualenv/seed/wheels/embed/__init__.py \
+        --replace-fail "$old" "$(sha256sum "$whl" | cut -d' ' -f1)"
+    done
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
