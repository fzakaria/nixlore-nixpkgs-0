From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] wasm-bindgen-cli_0_2_114: init at 0.2.114
Date: Sun, 15 Mar 2026 17:04:26 +0000
Message-ID: <500139.patch.9cf68348a960@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/9cf68348a96023bf2cf9d8aee6e400a7f91e3dea
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9d3d1d13a3c699423f6b890c3295b3b2fb189ae)
---
 .../wa/wasm-bindgen-cli_0_2_114/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_114/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_114/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_114/package.nix
new file mode 100644
index 000000000000..e4c46a6aa64e
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_114/package.nix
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
+    version = "0.2.114";
+    hash = "sha256-xrCym+rFY6EUQFWyWl6OPA+LtftpUAE5pIaElAIVqW0=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-Z8+dUXPQq7S+Q7DWNr2Y9d8GMuEdSnq00quUR0wDNPM=";
+  };
+}
