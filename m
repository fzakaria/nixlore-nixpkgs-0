From: "Javier Alvarez" <javier.alvarez@allthingsembedded.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-bindgen-cli_0_2_120: init at 0.2.120
Date: Wed, 29 Apr 2026 21:30:27 +0000
Message-ID: <514867.patch.db9449b57ed7@nixpkgs.nixlore.dev>
In-Reply-To: <514867@nixpkgs.nixlore.dev>
References: <514867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514867/commits/db9449b57ed7a32bec0cc8895a200837aea9584a
X-GitHub-Login: Javier-varez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
