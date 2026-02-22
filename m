From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libc: fix building for embedded targets
Date: Sun, 22 Feb 2026 00:04:22 +0000
Message-ID: <492894.patch.4f7aa89ec997@nixpkgs.nixlore.dev>
In-Reply-To: <492894@nixpkgs.nixlore.dev>
References: <492894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492894/commits/4f7aa89ec9976a71592b89a4198329d44cefba32
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I5e842dccd5c2c388477b8405e1eb3f2d6a6a6964
---
 pkgs/development/compilers/llvm/common/libc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index d5f6b0b55e39..0ab8e8ae5d92 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.optional isFullBuild python3Packages.pyyaml);
 
-  buildInputs = lib.optional isFullBuild linuxHeaders;
+  buildInputs = lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
 
   outputs = [ "out" ] ++ (lib.optional isFullBuild "dev");
 
