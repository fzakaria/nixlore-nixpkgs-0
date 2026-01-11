From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-adb-sync: init at 1.4.0
Date: Sun, 11 Jan 2026 06:01:44 +0000
Message-ID: <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
In-Reply-To: <478934@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934/commits/660fab09e5e50d4252216c9c12c278d22e0b0653
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lucas Hoffmann <lucc@posteo.de>
Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/be/better-adb-sync/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/be/better-adb-sync/package.nix

diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
new file mode 100644
index 000000000000..dc0fb89a7dd6
--- /dev/null
+++ b/pkgs/by-name/be/better-adb-sync/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  android-tools,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "better-adb-sync";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jb2170";
+    repo = "better-adb-sync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ghOpcnQEZiAEZOiVWhrHa66WgiyyYQZgTJEokJFKMRs=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  # The tool relies on the `adb` binary being available in the system
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ android-tools ]}"
+  ];
+
+  pythonImportsCheck = [
+    "BetterADBSync"
+  ];
+
+  meta = {
+    description = "Synchronize files between a PC and an Android device using ADB (Android Debug Bridge)";
+    homepage = "https://github.com/jb2170/better-adb-sync";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lucc
+      Misaka13514
+    ];
+    mainProgram = "adbsync";
+  };
+})
