From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixmate: init at 0.7.2
Date: Sat, 14 Feb 2026 10:28:24 +0000
Message-ID: <490346.patch.e4338224cc10@nixpkgs.nixlore.dev>
In-Reply-To: <490346@nixpkgs.nixlore.dev>
References: <490346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490346/commits/e4338224cc10241353be7181fd2d78f32af5c66c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixmate/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixmate/package.nix

diff --git a/pkgs/by-name/ni/nixmate/package.nix b/pkgs/by-name/ni/nixmate/package.nix
new file mode 100644
index 000000000000..0430c64b7cf0
--- /dev/null
+++ b/pkgs/by-name/ni/nixmate/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixmate";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "daskladas";
+    repo = "nixmate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Buabxhaq9P1u2zqRMGnFnCZczrxENa/Ux//F5wHkb1U=";
+  };
+
+  cargoHash = "sha256-c11NRt6qBNhj6JQeI7/80aYzuCY36ApsUWVnbRH7rRU=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "All your NixOS tools in one TUI — generations, rebuilds, services, errors, and more";
+    homepage = "https://github.com/daskladas/nixmate";
+    changelog = "https://github.com/daskladas/nixmate/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "nixmate";
+  };
+})
