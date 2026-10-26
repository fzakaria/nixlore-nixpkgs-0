From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustc: disable docs when the build platform can't run host binaries
Date: Mon, 26 Oct 2026 13:30:36 +0000
Message-ID: <579217.patch.e34221d642a0@nixpkgs.nixlore.dev>
In-Reply-To: <579217@nixpkgs.nixlore.dev>
References: <579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579217/commits/e34221d642a07639fe472cdd13e394a519aea3cc
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a62a502e24f7..d0dc62d76e04 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -273,6 +273,14 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals stdenv.targetPlatform.rust.isNoStdTarget [
       "--disable-docs"
     ]
+    ++ optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      # error_index_generator is built for the host and run at build time.
+      "--disable-docs"
+    ]
+    ++ optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      # https://github.com/rust-lang/rust/issues/92173
+      "--set=rust.jemalloc"
+    ]
     ++ optionals (useLLVM && !stdenv.targetPlatform.isFreeBSD) [
       # https://github.com/NixOS/nixpkgs/issues/311930
       "--llvm-libunwind=${if withBundledLLVM then "in-tree" else "system"}"
