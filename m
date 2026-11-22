From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rxtop: init at 0.2.0
Date: Sun, 22 Nov 2026 09:50:02 +0000
Message-ID: <591675.patch.c2fb2f23920e@nixpkgs.nixlore.dev>
In-Reply-To: <591675@nixpkgs.nixlore.dev>
References: <591675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591675/commits/c2fb2f23920eec7a6187e9eecbf914e1ebf126c6
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/rx/rxtop/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/rx/rxtop/package.nix

diff --git a/pkgs/by-name/rx/rxtop/package.nix b/pkgs/by-name/rx/rxtop/package.nix
new file mode 100644
index 000000000000..003f4180528f
--- /dev/null
+++ b/pkgs/by-name/rx/rxtop/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rxtop";
+  version = "0.2.0";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Vl+rp6NiAZMGRj9miHZ4Q0ME96bYlb9a77I3xG3W8QU=";
+  };
+
+  cargoHash = "sha256-Mzye0oqSmNG/wwiDmbLG/bgt0x3W9jgnOszaFdqLeOY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal process resource manager for the terminal";
+    homepage = "https://github.com/NikoPit/rxtop";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ NikoPit ];
+    mainProgram = "rxtop";
+  };
+})
