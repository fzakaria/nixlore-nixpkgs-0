From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.bintools: enable strictDeps, structuredAttrs
Date: Mon, 31 Aug 2026 17:30:51 +0000
Message-ID: <558479.patch.08d4bc9f7927@nixpkgs.nixlore.dev>
In-Reply-To: <558479@nixpkgs.nixlore.dev>
References: <558479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558479/commits/08d4bc9f792722b60a550418cd63f66130438a4e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bintools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index afa512a86a75..a9bf5e2c3af6 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -18,11 +18,13 @@ runCommand "${pname}-${version}"
   {
     inherit pname version;
     preferLocalBuild = true;
+    strictDeps = true;
     passthru = {
       isLLVM = true;
       inherit targetPrefix;
       inherit llvm lld;
     };
+    __structuredAttrs = true;
     meta = {
       inherit (llvm.meta) teams;
     };
