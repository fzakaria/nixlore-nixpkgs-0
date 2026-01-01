From: "agx" <agxr@genocide.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forth-lsp: init at 0.4.1-unstable-2025-12-18
Date: Thu, 01 Jan 2026 00:13:42 +0000
Message-ID: <475744.patch.e384c7c3c1cf@nixpkgs.nixlore.dev>
In-Reply-To: <475744@nixpkgs.nixlore.dev>
References: <475744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475744/commits/e384c7c3c1cfb54d347a3a47c348e515290e476b
X-GitHub-Login: agx-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forth-lsp/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/fo/forth-lsp/package.nix

diff --git a/pkgs/by-name/fo/forth-lsp/package.nix b/pkgs/by-name/fo/forth-lsp/package.nix
new file mode 100644
index 000000000000..fc46e84dae11
--- /dev/null
+++ b/pkgs/by-name/fo/forth-lsp/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "forth-lsp";
+  version = "0.4.1-unstable-2025-12-18";
+
+  src = fetchFromGitHub {
+    owner = "AlexanderBrevig";
+    repo = "forth-lsp";
+    rev = "22988d65b80f5b57e4157c9bf3fb3e9c0dafb3aa";
+    hash = "sha256-hj0fsUdP67/XPzxce44kdl8dKi8XYU++qjo7z0MX4Xs=";
+  };
+
+  cargoHash = "sha256-lvQIzRNpO0MugybUBjaFr2gYtsk5o7H9+jBId86ZEgU=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "LSP for the Forth programming language";
+    mainProgram = "forth-lsp";
+    homepage = "https://github.com/AlexanderBrevig/forth-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ agx ];
+  };
+}
