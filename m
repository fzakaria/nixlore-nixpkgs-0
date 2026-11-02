From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasm-bindgen-cli_0_2_130: init at 0.2.130
Date: Mon, 02 Nov 2026 04:04:07 +0000
Message-ID: <582081.patch.33d0d7d2d004@nixpkgs.nixlore.dev>
In-Reply-To: <582081@nixpkgs.nixlore.dev>
References: <582081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582081/commits/33d0d7d2d0049421da59df5f059db9068ba576b1
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/wasm-bindgen-cli_0_2_130/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_130/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_130/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_130/package.nix
new file mode 100644
index 000000000000..0a9408afae5f
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_130/package.nix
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
+    version = "0.2.130";
+    hash = "sha256-9Og1O/6/VC3sc5hBjoIWBErmLW2UHGMsTQO+6+m/dng=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-j81sUf1m5yXU4FJfGj7GV+hdqVCV8mRmNb0QIsMCjqw=";
+  };
+}
