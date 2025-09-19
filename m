From: "HadziqM" <dimascrazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hx-lsp: init at 0.2.11
Date: Fri, 19 Sep 2025 02:47:19 +0000
Message-ID: <444199.patch.73c46577d4dc@nixpkgs.nixlore.dev>
In-Reply-To: <444199@nixpkgs.nixlore.dev>
References: <444199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444199/commits/73c46577d4dc9211b8f3ad393565905c4f71ae85
X-GitHub-Login: HadziqM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hx/hx-lsp/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/hx/hx-lsp/package.nix

diff --git a/pkgs/by-name/hx/hx-lsp/package.nix b/pkgs/by-name/hx/hx-lsp/package.nix
new file mode 100644
index 000000000000..3d2a23d3883c
--- /dev/null
+++ b/pkgs/by-name/hx/hx-lsp/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hx-lsp";
+  version = "0.2.11";
+
+  src = fetchFromGitHub {
+    owner = "erasin";
+    repo = "hx-lsp";
+    tag = finalAttrs.version;
+    hash = "sha256-wTilbEK3BZehklAd+3SS2tW/vc8WEeMPUsYdDVRC/Ho=";
+  };
+
+  cargoHash = "sha256-dcGInrfWftClvzrxYZvrazm+IWWRfOZmxDJPKwu7GwM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  meta = {
+    description = "LSP tool providing custom code snippets and Code Actions for Helix Editor";
+    homepage = "https://github.com/erasin/hx-lsp";
+    changelog = "https://github.com/erasin/hx-lsp/releases/tag/${finalAttrs.version}";
+    mainProgram = "hx-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hadziqM ];
+  };
+})
