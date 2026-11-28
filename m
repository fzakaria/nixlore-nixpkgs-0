From: "Shen Junru" <frederickshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sjmcl-unwrapped: 1.4.1 -> 1.5.0
Date: Sat, 28 Nov 2026 14:53:56 +0000
Message-ID: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
In-Reply-To: <594593@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593/commits/636a35bdeeec997ae7b8ee65d0407517fbedfb99
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
index a72b73e5770d..be6b73191d9d 100644
--- a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cargo-tauri,
   fetchFromGitHub,
+  nix-update-script,
   nodejs,
   pnpm,
   pnpmConfigHook,
@@ -17,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sjmcl-unwrapped";
-  version = "1.4.1";
+  version = "1.5.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "UNIkeEN";
     repo = "SJMCL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WiIJfsJXvLsFc8bw7bJ4Gm93Bkt/vaveLbD4NKdbkY8=";
+    hash = "sha256-kfuhbe7LZfuqZvUFoVJ34KjXdxNFkDmjAdRgIndp4io=";
   };
 
-  cargoHash = "sha256-75dJmHXWBW88OHPvc8iSrYiLVyC49ARwzu7APMpxFGk=";
+  cargoHash = "sha256-JNKvVP4LEtCetUFfnDyDMHvku30h5SSMSP8xj42LOFk=";
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
@@ -45,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-3AeIVZQN3bgnEshF6tnYDXbmLSyXDOwUSN32mEXOi7g=";
+    hash = "sha256-lxl0fagv3YxgwFMrlngvf4n3202yFI6S0kpC9XaL1RA=";
   };
 
   nativeBuildInputs = [
@@ -67,6 +68,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open source Minecraft launcher designed by SJTU Minecraft Club";
     homepage = "https://mc.sjtu.cn/sjmcl";
