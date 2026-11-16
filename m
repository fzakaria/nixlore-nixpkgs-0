From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usblog: init at 0.2.0
Date: Mon, 16 Nov 2026 22:15:37 +0000
Message-ID: <589205.patch.d012aed0cd9f@nixpkgs.nixlore.dev>
In-Reply-To: <589205@nixpkgs.nixlore.dev>
References: <589205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589205/commits/d012aed0cd9faf14eebbfbbe55df800434906f99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB event collection and diff tool for Linux

https://github.com/inradii/usblog
---
 pkgs/by-name/us/usblog/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/us/usblog/package.nix

diff --git a/pkgs/by-name/us/usblog/package.nix b/pkgs/by-name/us/usblog/package.nix
new file mode 100644
index 000000000000..9c0e1ae35a3f
--- /dev/null
+++ b/pkgs/by-name/us/usblog/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usblog";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "inradii";
+    repo = "usblog";
+    tag = finalAttrs.version;
+    hash = "sha256-86OiIfSy+KVD96OKEk2CrQCGWrrhqnIeUeSDP/I9OBA=";
+  };
+
+  cargoHash = "sha256-JhH+BrHqFtMWXvRtMau+YyAj0N7hZfUfc3eZa9DHM5s=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "USB event collection and diff tool for Linux";
+    homepage = "https://github.com/inradii/usblog";
+    changelog = "https://github.com/inradii/usblog/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "usblog";
+    platforms = lib.platforms.linux;
+  };
+})
