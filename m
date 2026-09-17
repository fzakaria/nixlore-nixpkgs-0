From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] llvmPackages.libc: fix hwasan_symbolize shebang
Date: Thu, 17 Sep 2026 10:09:28 +0000
Message-ID: <564161.patch.caae18413246@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/caae184132466ecbdeac124150694e00e1cfac12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 8ca32ce10079..0fa1f243cbf8 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.optional needHdrGen python3Packages.pyyaml);
 
-  buildInputs = lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
+  buildInputs = [
+    python3
+  ]
+  ++ lib.optional (isFullBuild && stdenv.hostPlatform.isLinux) linuxHeaders;
 
   strictDeps = true;
 
