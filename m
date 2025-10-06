From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.tccbox: init at 0-unstable-2025-08-26
Date: Mon, 06 Oct 2025 10:24:13 +0000
Message-ID: <449089.patch.124f225546d7@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089/commits/124f225546d7150b33c4f52d38ba62ab2974a5fb
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tccbox/default.nix         | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/tccbox/default.nix

diff --git a/pkgs/development/python-modules/tccbox/default.nix b/pkgs/development/python-modules/tccbox/default.nix
new file mode 100644
index 000000000000..30d8bff69bd8
--- /dev/null
+++ b/pkgs/development/python-modules/tccbox/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  tinycc,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "tccbox";
+  version = "0-unstable-2025-08-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "metab0t";
+    repo = "tccbox";
+    rev = "c46dd0587b70fae9b0be2bf76a2ba13e3f293d3a";
+    hash = "sha256-cCaDbFDiQmmKY+MhALT5FY7e5929qzyvVJhhnmo6BIY=";
+  };
+
+  postPatch = ''
+    mkdir tinycc
+    cp --recursive ${tinycc.out} tinycc/tcc_dist
+    sed -i '/^[[:space:]]*build_tinycc()[[:space:]]*$/d' setup.py
+  '';
+
+  build-system = [ setuptools ];
+
+  postCheck = ''
+    tinycc/tcc_dist/bin/tcc test/fib.c -o test/fib
+    test/fib
+  '';
+
+  pythonImportsCheck = [ "tccbox" ];
+
+  meta = {
+    description = "PyPI package of tiny c compiler";
+    homepage = "https://github.com/metab0t/tccbox";
+    license = lib.licenses.lgpl2Only;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
