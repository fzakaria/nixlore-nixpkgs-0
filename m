From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/55] yaak: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:05 +0000
Message-ID: <582104.patch.cedd776a304e@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/cedd776a304ebcad6cb6bf5dba850010ff6472ce
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 3906f5f7c2f2..58f965e3138c 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wasm-pack
     wasm-bindgen-cli_0_2_121
     wrapGAppsHook3
+    cacert
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
@@ -89,13 +90,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  env.YAAK_CLI_NO_UPDATE_CHECK = "1";
-  # sqlite-wasm-rs compiles sqlite3.c to wasm at build time and requires a
-  # Clang with WebAssembly support. Use the unwrapped compiler to avoid Nix's
-  # hardening flags, which are not supported by the wasm32 target
-  env.CC_wasm32_unknown_unknown = "${llvmPackages.clang.cc}/bin/clang";
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    YAAK_CLI_NO_UPDATE_CHECK = "1";
+    # sqlite-wasm-rs compiles sqlite3.c to wasm at build time and requires a
+    # Clang with WebAssembly support. Use the unwrapped compiler to avoid Nix's
+    # hardening flags, which are not supported by the wasm32 target
+    CC_wasm32_unknown_unknown = "${llvmPackages.clang.cc}/bin/clang";
+  };
 
   # Only auto-patchelf the prebuilt CLI used during the build.
   dontAutoPatchelf = true;
