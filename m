From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.bintools: add pname and version
Date: Thu, 20 Nov 2025 03:41:16 +0000
Message-ID: <463361.patch.6f5150d0db5e@nixpkgs.nixlore.dev>
In-Reply-To: <463361@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361/commits/6f5150d0db5e7ad1ca84d8099e8f94ee42c8bbfb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the pname & version since `pkgs/stdenv/linux/default.nix`
inherits the version & appends a string to the name.
---
 pkgs/development/compilers/llvm/common/bintools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index fa3228ecff28..4b02a86d1baa 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -15,6 +15,8 @@ let
 in
 runCommand "llvm-binutils-${version}"
   {
+    pname = "llvm-binutils";
+    inherit version;
     preferLocalBuild = true;
     passthru = {
       isLLVM = true;
