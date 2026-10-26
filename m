From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustc: don't install llvm-tools when cross-compiling the compiler
Date: Mon, 26 Oct 2026 13:30:35 +0000
Message-ID: <579217.patch.fd3f27cf0914@nixpkgs.nixlore.dev>
In-Reply-To: <579217@nixpkgs.nixlore.dev>
References: <579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579217/commits/fd3f27cf0914eb263355bff00615a6b0f0722e35
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 3a4f9ba1f06c..a62a502e24f7 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -236,6 +236,11 @@ stdenv.mkDerivation (finalAttrs: {
       # doesn't work) to build a linker.
       "--disable-llvm-bitcode-linker"
     ]
+    ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # When cross-compiling the compiler, don't try to
+      # install llvm-tools (and rust-objcopy) into the sysroot.
+      "--set=rust.llvm-tools=false"
+    ]
     ++ optionals (!fastCross && stdenv.targetPlatform.config != "wasm32-unknown-none") [
       # See https://github.com/rust-lang/rust/issues/132802
       "--set=target.wasm32-unknown-unknown.optimized-compiler-builtins=false"
