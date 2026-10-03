From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasm-bindgen-cli_0_2_129: init
Date: Sat, 03 Oct 2026 13:58:26 +0000
Message-ID: <569827.patch.fabb006c3575@nixpkgs.nixlore.dev>
In-Reply-To: <569827@nixpkgs.nixlore.dev>
References: <569827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569827/commits/fabb006c3575e7912a23f469c33edd997f190166
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../wa/wasm-bindgen-cli_0_2_129/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_129/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_129/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_129/package.nix
new file mode 100644
index 000000000000..2cd8f82b75aa
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_129/package.nix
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
+    version = "0.2.129";
+    hash = "sha256-pcecKQd7E8Opw6bkFoE569epUi7gh5qpQF1e5PJY6V8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-vmUrWVU7kPJJxO5qIVeAkwQyWDELO1Z4Z5gitz2kco8=";
+  };
+}
