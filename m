From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] llvmPackages.llvm: fix shebangs for opt-viewer scripts
Date: Fri, 18 Sep 2026 22:24:33 +0000
Message-ID: <564731.patch.3a0ed81e60a6@nixpkgs.nixlore.dev>
In-Reply-To: <564731@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731/commits/3a0ed81e60a690e5722bf70284d0d48aa4101833
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 20a541a48229..2c807be571f2 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -298,6 +298,7 @@ stdenv.mkDerivation (
     buildInputs = [
       libxml2
       libffi
+      python3 # for opt-viewer scripts
     ]
     ++ optional enablePFM libpfm; # exegesis
 
