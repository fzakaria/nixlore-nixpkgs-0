From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskwatch: init at 0.1.1
Date: Sun, 31 May 2026 21:10:44 +0000
Message-ID: <526507.patch.1f56495c1b85@nixpkgs.nixlore.dev>
In-Reply-To: <526507@nixpkgs.nixlore.dev>
References: <526507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526507/commits/1f56495c1b857dfefcd89cf9e7fc9ac51c309b0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single-host, read-only disk diagnostics TUI

https://github.com/matthart1983/diskwatch
---
 pkgs/by-name/di/diskwatch/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/di/diskwatch/package.nix

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
new file mode 100644
index 000000000000..c5465d0814a6
--- /dev/null
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "diskwatch";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "matthart1983";
+    repo = "diskwatch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pveHyT3ljQQ9GdOMhZhcY7QD/pMvL3fLrbM6D5fO+h4=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-PufgQqJGsPMBcnNV/QXQnE/wrI4FAJWXLvoHEqLQm5k=";
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-V" ];
+
+  meta = {
+    description = "Single-host, read-only disk diagnostics TUI";
+    homepage = "https://github.com/matthart1983/diskwatch";
+    changelog = "https://github.com/matthart1983/diskwatch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "diskwatch";
+  };
+})
