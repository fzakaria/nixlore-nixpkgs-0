From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] llvmPackages.llvm: enable strictDeps
Date: Sat, 15 Aug 2026 20:48:45 +0000
Message-ID: <553112.patch.7eecbbd1a1b7@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/7eecbbd1a1b7d3d9302bfe878ba32e2a4010f94c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 74badbfbd169..51258273971c 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -283,6 +283,8 @@ stdenv.mkDerivation (
     ]
     ++ lib.optional stdenv.hostPlatform.isDarwin sysctl;
 
+    strictDeps = true;
+
     postPatch =
       optionalString stdenv.hostPlatform.isDarwin (
         ''
