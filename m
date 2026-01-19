From: "Anthony Butt" <anthony@abutt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] color-lsp: init at 0.2.2
Date: Mon, 19 Jan 2026 16:44:56 +0000
Message-ID: <481689.patch.21f5ffe36ce8@nixpkgs.nixlore.dev>
In-Reply-To: <481689@nixpkgs.nixlore.dev>
References: <481689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481689/commits/21f5ffe36ce8a347f738b6c5244c1b0b4913826f
X-GitHub-Login: tonybutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Butt <anthony@abutt.io>
---
 pkgs/by-name/co/color-lsp/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/co/color-lsp/package.nix

diff --git a/pkgs/by-name/co/color-lsp/package.nix b/pkgs/by-name/co/color-lsp/package.nix
new file mode 100644
index 000000000000..1607772ee192
--- /dev/null
+++ b/pkgs/by-name/co/color-lsp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "color-lsp";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "huacnlee";
+    repo = "color-lsp";
+    rev = "v${version}";
+    hash = "sha256-U0pTzW2PCgMxVsa1QX9MC249PXXL2KvRSN1Em2WvIeI=";
+  };
+
+  cargoHash = "sha256-etK+9fcKS+y+0C36vJrMkQ0yyVSpCW/DLKg4nTw3LrE=";
+
+  # Only build the color-lsp binary, not the zed extension
+  cargoBuildFlags = [
+    "-p"
+    "color-lsp"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "color-lsp"
+  ];
+
+  meta = {
+    description = "A document color language server supporting HEX, RGB, HSL, and named colors";
+    homepage = "https://github.com/huacnlee/color-lsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      tonybutt
+      matthiasbeyer
+    ];
+    mainProgram = "color-lsp";
+  };
+}
