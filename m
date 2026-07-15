From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wasm-bindgen-cli_0_2_125: init at 0.2.125
Date: Wed, 15 Jul 2026 15:12:46 +0000
Message-ID: <542267.patch.e2bed412634e@nixpkgs.nixlore.dev>
In-Reply-To: <542267@nixpkgs.nixlore.dev>
References: <542267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542267/commits/e2bed412634ea56baa59ae6bfc4ed2144a05aafd
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/wasm-bindgen-cli_0_2_125/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_125/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_125/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_125/package.nix
new file mode 100644
index 000000000000..0d6dbbafa557
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_125/package.nix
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
+    version = "0.2.125";
+    hash = "sha256-zRawtjxMOdTMX+mZaiNR3YYfTiZJhf9qj7kXSSeMxrc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-aZCfgR23Qb0Pn4Mm4ToMtuuRQqSJjXCR9li/VvP5CTM=";
+  };
+}
