From: "Javier Alvarez" <javier.alvarez@allthingsembedded.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Sun, 14 Jun 2026 02:01:15 +0000
Message-ID: <531530.patch.a6f0f5164c5c@nixpkgs.nixlore.dev>
In-Reply-To: <531530@nixpkgs.nixlore.dev>
References: <531530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531530/commits/a6f0f5164c5c9d783cfc30aa6823d13894c6420f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db9449b57ed7a32bec0cc8895a200837aea9584a)
---
 .../wa/wasm-bindgen-cli_0_2_120/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_120/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_120/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_120/package.nix
new file mode 100644
index 000000000000..3276efef463b
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_120/package.nix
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
+    version = "0.2.120";
+    hash = "sha256-Dkkx8Bhfk+y/jEz9Fzwytmv2N3Gj/7ST+5MlPRzzetU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-5Zu/Sh9aBMxB+KGC1MHWJAQ8PuE40M6lsenkpFEwJ6A=";
+  };
+}
