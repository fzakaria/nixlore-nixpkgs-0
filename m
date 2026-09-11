From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblk: init at 0-unstable-2026-06-30
Date: Fri, 11 Sep 2026 19:10:53 +0000
Message-ID: <562370.patch.d15d89ec0c3c@nixpkgs.nixlore.dev>
In-Reply-To: <562370@nixpkgs.nixlore.dev>
References: <562370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562370/commits/d15d89ec0c3c1e331c9d80d632881e849dce7211
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblk/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/liblk/package.nix

diff --git a/pkgs/by-name/li/liblk/package.nix b/pkgs/by-name/li/liblk/package.nix
new file mode 100644
index 000000000000..18e7a15fe6d2
--- /dev/null
+++ b/pkgs/by-name/li/liblk/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "liblk";
+  version = "0-unstable-2026-06-30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "R0rt1z2";
+    repo = "liblk";
+    rev = "75c8f14f16457b6c53d950d18d1ed7d2a665bed6";
+    hash = "sha256-e1YVOvZPbq5JbCzSfR723iBemcueT4XOh2svhTXpYUU=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.wheel
+  ];
+
+  dependencies = with python3Packages; [
+    pyasn1
+  ];
+
+  optional-dependencies = with python3Packages; {
+    dev = [
+      mypy
+      pytest
+      ruff
+    ];
+  };
+
+  pythonImportsCheck = [
+    "liblk"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tiny and simple library to tinker with MediaTek bootloader images (LK)";
+    homepage = "https://github.com/R0rt1z2/liblk";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+})
