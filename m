From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] wasm-bindgen-cli_0_2_125: init at 0.2.125
Date: Fri, 30 Oct 2026 23:31:23 +0000
Message-ID: <581187.patch.3005652fd4d9@nixpkgs.nixlore.dev>
In-Reply-To: <581187@nixpkgs.nixlore.dev>
References: <581187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581187/commits/3005652fd4d91e4c13b88477bfe029581c20913e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2bed412634ea56baa59ae6bfc4ed2144a05aafd)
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
