From: "0x2B" <nhagan345@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ufbt: init at 0.2.6
Date: Sat, 15 Aug 2026 00:09:47 +0000
Message-ID: <552825.patch.5f79a349d98e@nixpkgs.nixlore.dev>
In-Reply-To: <552825@nixpkgs.nixlore.dev>
References: <552825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552825/commits/5f79a349d98ed133b1e533c58bbf34c2c7c5777a
X-GitHub-Login: 0x2B-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufbt/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/uf/ufbt/package.nix

diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
new file mode 100644
index 000000000000..294514fa4dbe
--- /dev/null
+++ b/pkgs/by-name/uf/ufbt/package.nix
@@ -0,0 +1,41 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ufbt";
+  version = "0.2.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-TxqFiFhZjtLiW7q2ni6mBLwAdYw7Ho7PiXophmFXNjs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools-git-versioning<2" "setuptools-git-versioning"
+  '';
+
+  doCheck = false;
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    oslex
+  ];
+
+  meta = {
+    description = "Compact tool for building and debugging applications for Flipper Zero.";
+    homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ _0x2B ];
+    mainProgram = "ufbt";
+  };
+})
