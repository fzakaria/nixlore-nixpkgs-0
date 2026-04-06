From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntaqlite: init at 0.7.1
Date: Mon, 06 Apr 2026 02:21:34 +0000
Message-ID: <507147.patch.b98290ef02f6@nixpkgs.nixlore.dev>
In-Reply-To: <507147@nixpkgs.nixlore.dev>
References: <507147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507147/commits/b98290ef02f69751655d310d0112a9737508a747
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntaqlite/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/sy/syntaqlite/package.nix

diff --git a/pkgs/by-name/sy/syntaqlite/package.nix b/pkgs/by-name/sy/syntaqlite/package.nix
new file mode 100644
index 000000000000..4f02bffe75b6
--- /dev/null
+++ b/pkgs/by-name/sy/syntaqlite/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "syntaqlite";
+  version = "0.7.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "LalitMaganti";
+    repo = "syntaqlite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v+QRu8fgafryp4jN9lAxZybe6r1MKRxn0xolx9GYKXA=";
+  };
+
+  cargoHash = "sha256-BldZR7ElAwp1OVk0D22Y/+vyFz+eR/+EoGihqHLzEOg=";
+
+  # CLI contains MCP and LSP
+  buildAndTestSubdir = "syntaqlite-cli";
+
+  buildFeatures = [ "default" ];
+
+  # Some integration tests require a live SQLite database or network access
+  checkFlags = [
+    "--skip=integration"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Fast, accurate SQLite SQL formatter, validator, and language server — built on SQLite's own grammar";
+    homepage = "https://syntaqlite.com";
+    changelog = "https://github.com/LalitMaganti/syntaqlite/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "syntaqlite";
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
