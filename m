From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] swiftPackages.swift: drop SysRoot replacements that fail to apply
Date: Mon, 29 Sep 2025 20:19:54 +0000
Message-ID: <447292.patch.60a9738efa61@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/60a9738efa6153949da0838600842d0856a661c5
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These replacements didn't apply cleanly to Swift 5.8 anyway, we just
didn't notice. They don't appear to cause any problems and regardless,
the goal is "no more broken than before"
---
 pkgs/development/compilers/swift/compiler/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 530106713479..e7b1f84d9941 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -382,8 +382,6 @@ stdenv.mkDerivation {
 
      ${lib.optionalString stdenv.hostPlatform.isLinux ''
        substituteInPlace llvm-project/clang/lib/Driver/ToolChains/Linux.cpp \
-         --replace-fail 'SysRoot + "/lib' '"${glibc}/lib" "' \
-         --replace-fail 'SysRoot + "/usr/lib' '"${glibc}/lib" "' \
          --replace-fail 'LibDir = "lib";' 'LibDir = "${glibc}/lib";' \
          --replace-fail 'LibDir = "lib64";' 'LibDir = "${glibc}/lib";' \
          --replace-fail 'LibDir = X32 ? "libx32" : "lib64";' 'LibDir = "${glibc}/lib";'
