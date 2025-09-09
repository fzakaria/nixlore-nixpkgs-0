From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wa-crypt-tools: init at 0.1.0
Date: Tue, 09 Sep 2025 18:59:17 +0000
Message-ID: <441555.patch.62f279f6caea@nixpkgs.nixlore.dev>
In-Reply-To: <441555@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555/commits/62f279f6caea9fd5cb654a3a4cf20877dbc3d2b3
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wa-crypt-tools/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/wa/wa-crypt-tools/package.nix

diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
new file mode 100644
index 000000000000..2ab58fbb6441
--- /dev/null
+++ b/pkgs/by-name/wa/wa-crypt-tools/package.nix
@@ -0,0 +1,41 @@
+{
+  python3Packages,
+  lib,
+  versionCheckHook,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wa-crypt-tools";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "wa_crypt_tools";
+    inherit version;
+    hash = "sha256-E/k2lKxlBxUDnfbeELHBi3sML3T+BQJ3zPHh4hGviJ4=";
+  };
+
+  build-system = [
+    python3Packages.setuptools-scm
+  ];
+
+  dependencies = [
+    python3Packages.javaobj-py3
+    python3Packages.pycryptodomex
+    python3Packages.protobuf5
+  ];
+
+  # The program does not provide a --version flag.
+  dontVersionCheck = true;
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  meta = {
+    description = "Manage WhatsApp .crypt12, .crypt14 and .crypt15 files";
+    mainProgram = "wadecrypt";
+    homepage = "https://github.com/ElDavoo/wa-crypt-tools";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kmein ];
+  };
+}
