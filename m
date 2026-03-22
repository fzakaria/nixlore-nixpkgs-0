From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unoserver: init at 3.6
Date: Sun, 22 Mar 2026 13:53:27 +0000
Message-ID: <502210.patch.a3c47ee9d7d7@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210/commits/a3c47ee9d7d7e592b2d7fbc675a9ea9a62f95591
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/un/unoserver/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/un/unoserver/package.nix

diff --git a/pkgs/by-name/un/unoserver/package.nix b/pkgs/by-name/un/unoserver/package.nix
new file mode 100644
index 000000000000..22c23cdad968
--- /dev/null
+++ b/pkgs/by-name/un/unoserver/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "unoserver";
+  version = "3.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "unoconv";
+    repo = "unoserver";
+    tag = finalAttrs.version;
+    hash = "sha256-tQ/e2L8r0LSDJkXbtd6ygleXn1Z9uhXYoaJN6PVFGZU=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  pythonImportsCheck = [
+    "unoserver"
+  ];
+
+  meta = {
+    description = "LibreOffice as a server for converting documents.";
+    homepage = "https://github.com/unoconv/unoserver";
+    changelog = "https://github.com/unoconv/unoserver/blob/${finalAttrs.src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    mainProgram = "unoserver";
+    # windows and macos support untested https://github.com/unoconv/unoserver#installation
+    platforms = lib.platforms.linux;
+  };
+})
