From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/82] swiftPackages.swift: symlink libclang for better toolchain compatibility
Date: Wed, 14 Oct 2026 12:57:29 +0000
Message-ID: <574002.patch.2243767faa2e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/2243767faa2e76ce87a207d291c28464539ba1b7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift Build in particular expects to load libclang from the toolchain.
---
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index fab0f7588acc..08b8be98d361 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -170,6 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
       done
     fi
 
+    # Swift Build expects to find and load libclang from the toolchain.
+    ln -s ${lib.escapeShellArg (lib.getLib llvmPackages.libclang)}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary} "$out/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}"
+
     # Propagated inputs in `$dev/nix-support` have to be substituted to use this derivation instead of swiftc.
     for f in "$out/nix-support/"*; do
       orig=$(readlink "$f")
