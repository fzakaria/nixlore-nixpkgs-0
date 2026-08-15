From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] llvmPackages.tblgen: enable strictDeps
Date: Sat, 15 Aug 2026 20:48:51 +0000
Message-ID: <553112.patch.bbd1098378d3@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/bbd1098378d335ad2e8976a93a793ce7e57faafe
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/tblgen.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 36b1320bfd3b..b59bc87b2c88 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -95,6 +95,8 @@ let
       updateAutotoolsGnuConfigScriptsHook
     ];
 
+    strictDeps = true;
+
     cmakeFlags = [
       # Projects with tablegen-like tools.
       "-DLLVM_ENABLE_PROJECTS=${
