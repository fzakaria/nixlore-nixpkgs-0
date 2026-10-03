From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wasm-bindgen-cli_0_2_128: init
Date: Sat, 03 Oct 2026 13:58:25 +0000
Message-ID: <569827.patch.5bafd066a039@nixpkgs.nixlore.dev>
In-Reply-To: <569827@nixpkgs.nixlore.dev>
References: <569827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569827/commits/5bafd066a03951c1d23ef7dd2f21055e69f25683
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../wa/wasm-bindgen-cli_0_2_128/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_128/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_128/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_128/package.nix
new file mode 100644
index 000000000000..938ad89378c4
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_128/package.nix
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
+    version = "0.2.128";
+    hash = "sha256-a7lcXJnnZkYReja+iUO7NqqrWyv3toxnUgQb8s4IS5s=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-R1Tas33Ursy8kqsxguAkG0ZhNed2n5uFTAhw1l2qlLY=";
+  };
+}
