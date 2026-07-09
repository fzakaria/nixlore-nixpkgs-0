From: "Riventh" <friedchicken75@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasm-bindgen-cli_0_2_122: init at 0.2.122
Date: Thu, 09 Jul 2026 21:55:02 +0000
Message-ID: <540121.patch.a56f450d653f@nixpkgs.nixlore.dev>
In-Reply-To: <540121@nixpkgs.nixlore.dev>
References: <540121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540121/commits/a56f450d653f13b0f1bd30c807e8b1d65dee658b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5)
(cherry picked from commit b5f7917921511aa0616ae9cbd31c9b676de65d92)
---
 .../wa/wasm-bindgen-cli_0_2_122/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_122/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_122/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_122/package.nix
new file mode 100644
index 000000000000..8de107307715
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_122/package.nix
@@ -0,0 +1,19 @@
+{
+  buildWasmBindgenCli,
+  fetchCrate,
+  rustPlatform,
+}:
+
+buildWasmBindgenCli rec {
+  src = fetchCrate {
+    pname = "wasm-bindgen-cli";
+    version = "0.2.122";
+    hash = "sha256-vO4RSxi/sMWxmsEs3GuljdMfIRSu75A+Q+c5wgYToRU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-Inup6vvJSG5ghNyeDPyZbfZo4d0LsMG2OJfStoaeDBs=";
+  };
+}
