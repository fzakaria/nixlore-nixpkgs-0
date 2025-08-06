From: "Alden Parker" <ajparker1401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] asus-wmi-screenpad-ctl: init at 1.0.0
Date: Wed, 06 Aug 2025 11:24:34 +0000
Message-ID: <431422.patch.e3bf731faf01@nixpkgs.nixlore.dev>
In-Reply-To: <431422@nixpkgs.nixlore.dev>
References: <431422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431422/commits/e3bf731faf015377fa54071a54a24e0c889aa2bf
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix

vscode: 1.101.1 -> 1.101.2

fix

(cherry picked from commit 72b76af1f2be066001d6efd596eb687555c23dae)
---
 .../as/asus-wmi-screenpad-ctl/package.nix     | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix

diff --git a/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix b/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix
new file mode 100644
index 000000000000..aa1b7241145b
--- /dev/null
+++ b/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  version = "1.0.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "asus-wmi-screenpad-ctl";
+  inherit version;
+
+  src = fetchFromGitHub {
+    repo = "asus-wmi-screenpad-ctl";
+    owner = "aldenparker";
+    tag = "v${version}";
+    hash = "sha256-TV61Kh8A7PFJPRONqeCK1xEK2AHfiV/eoZOCL0SZ+5M=";
+  };
+
+  cargoHash = "sha256-ZluFoV9TclY6NOB5sHBN+1ht3zovmb4H+q7qT/Ywwmc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Brightness control program for the asus-wmi-screenpad kernel module";
+    mainProgram = "asus-wmi-screenpad-ctl";
+    homepage = "https://github.com/aldenparker/asus-wmi-screenpad-ctl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aldenparker ];
+    platforms = lib.platforms.linux;
+  };
+}
