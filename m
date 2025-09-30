From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] darwin.dyld: work around lack of LLVM 21 support in Meson
Date: Tue, 30 Sep 2025 01:45:02 +0000
Message-ID: <447364.patch.674bfaab7038@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/674bfaab7038d1d28d5f1a9151c02cdedaddaa49
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
index 869d4b3ea9da..b034abb7d01f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
@@ -6,6 +6,7 @@
   cmake,
   llvmPackages,
   openssl,
+  pkgsBuildHost,
   pkg-config,
   stdenvNoCC,
   fetchurl,
@@ -162,6 +163,7 @@ mkAppleDerivation {
 
   nativeBuildInputs = [
     cmake # CMake is required for Meson to find LLVM as a dependency.
+    (lib.getDev pkgsBuildHost.llvm) # Workaround Meson limitations with LLVM 21.
     pkg-config
   ];
 
