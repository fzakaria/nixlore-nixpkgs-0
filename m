From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsplug: init at 7
Date: Sat, 23 May 2026 21:51:25 +0000
Message-ID: <523472.patch.7af5f08b37fa@nixpkgs.nixlore.dev>
In-Reply-To: <523472@nixpkgs.nixlore.dev>
References: <523472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523472/commits/7af5f08b37fad98116c2b7f9b0f861db942fc66d
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacement for lsusb that shows more useful info and less useless info.

https://youtu.be/nAYND-fDETc
https://git.sr.ht/~martijnbraam/lsplug
---
 pkgs/by-name/ls/lsplug/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ls/lsplug/package.nix

diff --git a/pkgs/by-name/ls/lsplug/package.nix b/pkgs/by-name/ls/lsplug/package.nix
new file mode 100644
index 000000000000..23ac2a7f9adc
--- /dev/null
+++ b/pkgs/by-name/ls/lsplug/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromSourcehut,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lsplug";
+  version = "7";
+  pyproject = true;
+
+  src = fetchFromSourcehut {
+    owner = "~martijnbraam";
+    repo = "lsplug";
+    tag = finalAttrs.version;
+    hash = "sha256-eY9XNEdJfQREKroxsuPlv3CKqNX/XiMEnN8TdGYGa+g=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "lsplug"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Replacement for lsusb that shows more useful info and less useless info";
+    homepage = "https://git.sr.ht/~martijnbraam/lsplug";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      Luflosi
+    ];
+    mainProgram = "lsplug";
+  };
+})
