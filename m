From: "Wojciech Sipak" <wsipak@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kconfig-lsp: init at 0.4.0
Date: Sat, 26 Sep 2026 18:13:32 +0000
Message-ID: <567214.patch.1b039a086396@nixpkgs.nixlore.dev>
In-Reply-To: <567214@nixpkgs.nixlore.dev>
References: <567214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567214/commits/1b039a086396bef01efdb965fe47cb8adb61af43
X-GitHub-Login: wsipak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kconfig-lsp/package.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/kc/kconfig-lsp/package.nix

diff --git a/pkgs/by-name/kc/kconfig-lsp/package.nix b/pkgs/by-name/kc/kconfig-lsp/package.nix
new file mode 100644
index 000000000000..9e93b0118bdc
--- /dev/null
+++ b/pkgs/by-name/kc/kconfig-lsp/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkgs,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kconfig-lsp";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cccheng";
+    repo = "kconfig-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TfJfFu8l8XM4KDp+CpFnH+gdneKEULe/K0XM+Ua0G+c=";
+  };
+
+  cargoHash = "sha256-kEPfQa+Zv7M/KWE6NZX2HU8TWVESsusPiqVOiuoCtUM=";
+
+  meta = {
+    description = "Language server for the Kconfig configuration language used in Linux, Zephyr, U-Boot, coreboot, and other projects";
+    homepage = "https://github.com/cccheng/kconfig-lsp";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "kconfig-lsp";
+  };
+})
