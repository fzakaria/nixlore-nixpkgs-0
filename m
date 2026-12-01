From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.llvmPackages.clang: add libedit to build inputs
Date: Tue, 01 Dec 2026 11:52:20 +0000
Message-ID: <596074.patch.fe27746a795b@nixpkgs.nixlore.dev>
In-Reply-To: <596074@nixpkgs.nixlore.dev>
References: <596074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596074/commits/fe27746a795b3d87d8b14c758b2ad9961d16f7cf
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required after libedit was added in https://github.com/NixOS/nixpkgs/pull/300157.
---
 .../compilers/swift/by-name/ll/llvmPackages/package.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 73f3e0b2b2a3..3f8778531530 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -8,6 +8,7 @@
   darwin,
   fetchFromGitHub,
   generateSplicesForMkScope,
+  libedit,
   libuuid,
   lld,
   llvmPackages,
@@ -121,6 +122,9 @@ let
           libclang =
             let
               clangWithLauncher = prev.libclang.overrideAttrs (old: {
+                buildInputs =
+                  (old.buildInputs or [ ])
+                  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libedit) [ libedit ];
                 separateDebugInfo = false; # Otherwise, the debug output is huge (too large for Hydra).
                 postInstall = (old.postInstall or "") + ''
                   moveToOutput bin/clang-deps-launcher.py "$python"
