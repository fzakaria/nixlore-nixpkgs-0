From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages*.bintools-unwrapped: set pname and version
Date: Sat, 14 Feb 2026 14:53:54 +0000
Message-ID: <490414.patch.0bc058e5dc1b@nixpkgs.nixlore.dev>
In-Reply-To: <490414@nixpkgs.nixlore.dev>
References: <490414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490414/commits/0bc058e5dc1bd37e7a4df55f98dbba13e403acb4
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bintools.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index fa3228ecff28..64d165a0f21f 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -9,12 +9,14 @@
 }:
 
 let
+  pname = "llvm-binutils";
   targetPrefix = lib.optionalString (
     stdenv.hostPlatform != stdenv.targetPlatform
   ) "${stdenv.targetPlatform.config}-";
 in
-runCommand "llvm-binutils-${version}"
+runCommand "${pname}-${version}"
   {
+    inherit pname version;
     preferLocalBuild = true;
     passthru = {
       isLLVM = true;
