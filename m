From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: pin Ninja to 1.11.1 again on Linux for staging-next
Date: Tue, 13 Oct 2026 19:57:13 +0000
Message-ID: <573741.patch.9fbc684ecdf1@nixpkgs.nixlore.dev>
In-Reply-To: <573741@nixpkgs.nixlore.dev>
References: <573741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573741/commits/9fbc684ecdf1963d9a501dd75e770d1b1dbc2a24
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The is still an issue. It was exposed in Hydra building the stage 1
Swift 6.3.3 on both aarch64-linux and x86_64-linux.

See:
- aarch64-linux: https://hydra.nixos.org/log/c6ils7cggvnmbvlx5nkcjp8fpqygx76p-swiftc-bootstrap-6.3.3.drv
- x86_64-linux: https://hydra.nixos.org/log/69hilvax36w319s6aqfs4v62yar6yxqn-swiftc-bootstrap-6.3.3.drv
---
 .../compilers/swift/by-name/sw/swiftc/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index f51fcec45e89..e9df9f216292 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -14,6 +14,7 @@
   llvmPackages,
   llvm_libtool,
   ninja,
+  ninja_1_11,
   patchesForVersion,
   perl,
   python3,
@@ -88,6 +89,18 @@ let
 
   inherit (darwin) sigtool;
 
+  # https://github.com/NixOS/nixpkgs/issues/327836
+  # Fail to build with ninja 1.13 when NIX_BUILD_CORES is low (Hydra or Github Actions).
+  # Can reproduce using `nix --option cores 2 build -f . swift`.
+  # Until we find out the exact cause, pin ninja to version 1.11.1.
+  # Note: While upstream is pinned to a newer version of Ninja now, it still has this problem.
+  # TODO(@reckenrode): Make unconditional on staging after staging-next merge.
+  ninja' =
+    if lib.versions.majorMinor swift_release == "6.3" && stdenv.hostPlatform.isLinux then
+      ninja_1_11
+    else
+      ninja;
+
   doCheck = false; # TODO: Implement tests per https://github.com/swiftlang/swift/blob/main/docs/Testing.md.
 
   dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;
@@ -310,7 +323,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    ninja
+    ninja'
     perl # For pod2man
     python3
     swift
