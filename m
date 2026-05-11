From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] npf-renderer: init at 0.13.0
Date: Mon, 11 May 2026 23:10:57 +0000
Message-ID: <519189.patch.42e59ec06450@nixpkgs.nixlore.dev>
In-Reply-To: <519189@nixpkgs.nixlore.dev>
References: <519189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519189/commits/42e59ec064502f2fccf33ebbb4280cb35ff018bb
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npf-renderer/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/np/npf-renderer/package.nix

diff --git a/pkgs/by-name/np/npf-renderer/package.nix b/pkgs/by-name/np/npf-renderer/package.nix
new file mode 100644
index 000000000000..4dc1a3bb17dd
--- /dev/null
+++ b/pkgs/by-name/np/npf-renderer/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "npf-renderer";
+  version = "0.13.0";
+  format = "pyproject";
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "npf_renderer";
+    inherit (finalAttrs) version;
+    hash = "sha256-u75HfEeNAlhCTwgJb3De1FPXKriNCn9UwkeIqBDBwgQ=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dominate
+    intervaltree
+    orjson
+  ];
+
+  pythonImportsCheck = [ "npf_renderer" ];
+
+  meta = {
+    description = "Renderer for Tumblr Neue Post Format";
+    longDescription = ''
+      Python library and renderer for Tumblr's Neue Post Format (NPF),
+      used to transform complex post structures into clean HTML.
+    '';
+    homepage = "https://github.com/syeopite/npf-renderer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
