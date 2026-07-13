From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ctxrs: init at 0.24.0
Date: Mon, 13 Jul 2026 17:25:14 +0000
Message-ID: <541537.patch.ac4c1606dd32@nixpkgs.nixlore.dev>
In-Reply-To: <541537@nixpkgs.nixlore.dev>
References: <541537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541537/commits/ac4c1606dd32e488b6862712bdca4fafa2e2f003
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ctxrs/ctx

Assisted-by: nix-init
---
 pkgs/by-name/ct/ctxrs/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctxrs/package.nix

diff --git a/pkgs/by-name/ct/ctxrs/package.nix b/pkgs/by-name/ct/ctxrs/package.nix
new file mode 100644
index 000000000000..7c9cf6766605
--- /dev/null
+++ b/pkgs/by-name/ct/ctxrs/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  oniguruma,
+  sqlite,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ctxrs";
+  version = "0.24.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ctxrs";
+    repo = "ctx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ctlDglcgUA34qxsOGxLktUS6cLUK0wMcnb3HrHjyz3Y=";
+  };
+
+  cargoHash = "sha256-868tSR3GjN/WvYHG738iBW0VwxnhndUxZ7fSo7OsFzo=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    oniguruma
+    sqlite
+    zstd
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast local search across your past coding agent sessions";
+    homepage = "https://github.com/ctxrs/ctx";
+    changelog = "https://github.com/ctxrs/ctx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "ctx";
+  };
+})
