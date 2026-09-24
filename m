From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swiftPackages.llvmPackages.libclang: disable separate debug output
Date: Thu, 24 Sep 2026 20:16:00 +0000
Message-ID: <566620.patch.4414b128b898@nixpkgs.nixlore.dev>
In-Reply-To: <566620@nixpkgs.nixlore.dev>
References: <566620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566620/commits/4414b128b898d0c99c7258db5b33f9f709bfa23d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separate debug info is huge (8+ GiB), which prevents Swift from
building on Hydra.
---
 .../compilers/swift/by-name/ll/llvmPackages/package.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 8818d083d358..110d0957a391 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -62,6 +62,7 @@ in
       libclang =
         let
           clangWithLauncher = prev.libclang.overrideAttrs (old: {
+            separateDebugInfo = false; # Otherwise, the debug output is huge (too large for Hydra).
             postInstall = (old.postInstall or "") + ''
               moveToOutput bin/clang-deps-launcher.py "$python"
             '';
