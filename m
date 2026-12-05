From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: add loongarch64-linux support
Date: Sat, 05 Dec 2026 17:22:39 +0000
Message-ID: <598035.patch.f307483067c3@nixpkgs.nixlore.dev>
In-Reply-To: <598035@nixpkgs.nixlore.dev>
References: <598035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598035/commits/f307483067c360721e985dbcada77b38d1109617
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index be43e8092833..95a4a0caadf8 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -9,6 +9,7 @@
   protobuf,
   installShellFiles,
   makeBinaryWrapper,
+  rust-bindgen,
   versionCheckHook,
   librusty_v8 ? callPackage ./rusty-v8 { },
   aws-lc,
@@ -88,6 +89,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     makeBinaryWrapper
   ]
+  # Failure invoking external bindgen! External bindgen command failed.
+  ++ lib.optionals stdenv.hostPlatform.isLoongArch64 [ rust-bindgen ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ lld ];
 
   configureFlags = lib.optionals stdenv.cc.isClang [
@@ -145,6 +148,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
           "x64"
         else if stdenv.hostPlatform.isRiscV64 then
           "riscv64"
+        else if stdenv.hostPlatform.isLoongArch64 then
+          "loongarch64"
         else
           throw "Unsupported architecture";
     in
@@ -318,6 +323,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "riscv64-linux"
+      "loongarch64-linux"
       "aarch64-darwin"
     ];
   };
