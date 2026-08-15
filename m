From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] llvmPackages.libc: enable structuredAttrs
Date: Sat, 15 Aug 2026 20:48:33 +0000
Message-ID: <553112.patch.5b81c7d85710@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/5b81c7d85710070fdbf525d2e015b887c5b56f42
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index e417e9b4d02d..554035d13992 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -101,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit isFullBuild;
   };
 
+  __structuredAttrs = true;
+
   meta = llvm_meta // {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://libc.llvm.org/";
