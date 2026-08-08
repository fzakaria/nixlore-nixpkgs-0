From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_15.webadmin: fixes wasm-bindgen deplicate exports
Date: Sat, 08 Aug 2026 07:27:16 +0000
Message-ID: <550413.patch.bb15a89db098@nixpkgs.nixlore.dev>
In-Reply-To: <550413@nixpkgs.nixlore.dev>
References: <550413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550413/commits/bb15a89db0981008ec4186dcb9531696cce07491
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_0_15/webadmin.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart_0_15/webadmin.nix b/pkgs/by-name/st/stalwart_0_15/webadmin.nix
index 9d0210bd3bbc..f6c3cbee6a93 100644
--- a/pkgs/by-name/st/stalwart_0_15/webadmin.nix
+++ b/pkgs/by-name/st/stalwart_0_15/webadmin.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   stalwart_0_15,
   fetchFromGitHub,
+  fetchpatch,
   trunk,
   tailwindcss_3,
   fetchNpmDeps,
@@ -15,6 +16,24 @@
   zip,
 }:
 
+let
+
+  # apply upstream fix https://github.com/wasm-bindgen/wasm-bindgen/pull/4380,
+  # as we cannot change the wasm-bindgen version, as it's pinned to 0.2.93.
+  wasmBindgenCliPatched =
+    let
+      wasmBindgenCliDedupExportsPatch = fetchpatch {
+        url = "https://github.com/wasm-bindgen/wasm-bindgen/commit/b375e974cf30a203f1ea7f6320ad32759c5cb9e6.patch";
+        relative = "crates/cli-support";
+        hash = "sha256-pejDKqNbtlpLLqNcdpwgxDSxsGxyv5V8/QeK+OCY3qw=";
+      };
+    in
+    wasm-bindgen-cli_0_2_93.overrideAttrs (old: {
+      postPatch = (old.postPatch or "") + ''
+        patch -p1 -d "$cargoDepsCopy"/*/wasm-bindgen-cli-support-* < ${wasmBindgenCliDedupExportsPatch}
+      '';
+    });
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "webadmin";
   version = "0.1.37";
@@ -46,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tailwindcss_3
     trunk
     # needs to match with wasm-bindgen version in upstreams Cargo.lock
-    wasm-bindgen-cli_0_2_93
+    wasmBindgenCliPatched
 
     zip
   ];
