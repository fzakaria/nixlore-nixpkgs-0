From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasm-bindgen-cli_0_2_127: init at 0.2.127
Date: Thu, 20 Aug 2026 14:07:14 +0000
Message-ID: <554710.patch.b74765c39381@nixpkgs.nixlore.dev>
In-Reply-To: <554710@nixpkgs.nixlore.dev>
References: <554710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554710/commits/b74765c393813b845c6c0d1bcacdba91d76d7ad0
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/wasm-bindgen-cli_0_2_127/package.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_127/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_127/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_127/package.nix
new file mode 100644
index 000000000000..9e8175bd9e9f
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_127/package.nix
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
+    version = "0.2.127";
+    hash = "sha256-di+qBAdd7pENLiIB9CoZoab+W5xeDoByMREcCGTSzWo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    inherit (src) pname version;
+    hash = "sha256-FTv2GZIAQs0ePdIZXIXil7JbZ6kIT05VG6vqC1qNFxQ=";
+  };
+}
