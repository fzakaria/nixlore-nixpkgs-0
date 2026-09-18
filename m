From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] llvmPackages.libc: fix hwasan_symbolize shebang
Date: Fri, 18 Sep 2026 22:24:36 +0000
Message-ID: <564731.patch.ef1c1137709d@nixpkgs.nixlore.dev>
In-Reply-To: <564731@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731/commits/ef1c1137709dfb589c928bb23ef53984a6a5bbd7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 462ad355317e..9ecd7577139d 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.optional needHdrGen python3Packages.pyyaml);
 
-  buildInputs = lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
+  buildInputs = [
+    python3
+  ]
+  ++ lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
 
   strictDeps = true;
 
