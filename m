From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dumpyara: init at 1.1.0
Date: Mon, 15 Sep 2025 09:24:40 +0000
Message-ID: <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
In-Reply-To: <443108@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108/commits/2da27b8c58f189e1249902f0182e4a1cc333c94b
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/du/dumpyara/package.nix | 83 ++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/du/dumpyara/package.nix

diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
new file mode 100644
index 000000000000..3ace3aafdc9d
--- /dev/null
+++ b/pkgs/by-name/du/dumpyara/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  runCommand,
+  python3Packages,
+  fetchFromGitHub,
+  callPackage,
+  nix-update-script,
+  _7zz,
+  android-tools,
+  cpio,
+  dumpyara,
+  erofs-utils,
+  squashfsTools,
+  zip,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "dumpyara";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sebaubuntu-python";
+    repo = "dumpyara";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V7SX1XR+De3py6B3Fmqn1IehN0sGPxUKJ0YlGpBPHG4=";
+  };
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    brotli
+    liblp
+    lz4
+    protobuf5
+    py7zr
+    sebaubuntu-libs
+    zstandard
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      _7zz
+      android-tools
+      cpio
+      erofs-utils
+    ])
+  ];
+
+  passthru = {
+    tests.requiredTools =
+      runCommand "check-required-tools"
+        {
+          nativeBuildInputs = [
+            android-tools
+            dumpyara
+            squashfsTools
+            zip
+          ];
+        }
+        ''
+          echo foo > bar.txt
+          mkbootimg --kernel bar.txt -o boot.img
+          mksquashfs bar.txt system.img
+          zip system.zip *.img
+          dumpyara system.zip
+          touch $out
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Android firmware dumper";
+    homepage = "https://github.com/sebaubuntu-python/dumpyara";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "dumpyara";
+  };
+})
