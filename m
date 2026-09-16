From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celler: init at 0-unstable-2026-11-09
Date: Wed, 16 Sep 2026 10:19:04 +0000
Message-ID: <563840.patch.da8bab65815b@nixpkgs.nixlore.dev>
In-Reply-To: <563840@nixpkgs.nixlore.dev>
References: <563840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563840/commits/da8bab65815b2802086a3fd29b04d312a0016e42
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celler/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ce/celler/package.nix

diff --git a/pkgs/by-name/ce/celler/package.nix b/pkgs/by-name/ce/celler/package.nix
new file mode 100644
index 000000000000..74256b17f9ac
--- /dev/null
+++ b/pkgs/by-name/ce/celler/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  sqlite,
+  xz,
+  zstd,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "celler";
+  version = "0-unstable-2026-11-09";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "celler-cache";
+    repo = "celler";
+    rev = "590c6bca864a5614dd8b94a0b8862eeefb9d3a77";
+    hash = "sha256-G2L8usGIrwlTnVhZZ51hADsHtfjyYsEGgjP7FdV8Z0E=";
+  };
+
+  cargoHash = "sha256-qSuxxNxytV1yTMrwN40VbEvtrFt49dwE0WbKbQefkFU=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+    xz
+    zstd
+  ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  checkFlags = [
+    # Failed to connect to the Nix store: StoreConnectError { reason: "No such file or directory (os error 2)" }
+    "--skip=nix_store::tests::"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-tenant Nix Binary Cache";
+    homepage = "https://github.com/celler-cache/celler";
+    changelog = "https://github.com/celler-cache/celler/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ blitz ];
+    mainProgram = "celler";
+  };
+})
