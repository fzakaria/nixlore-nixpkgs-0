From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/54] swift: pin Ninja to 1.11.1 on all platforms
Date: Tue, 13 Oct 2026 03:49:48 +0000
Message-ID: <573476.patch.6402839229d6@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/6402839229d6ec3a6d47698d6f5705d8b28e5e1f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swiftc/package.nix      | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index e9df9f216292..cec3e66d5cea 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -13,7 +13,6 @@
   libxml2,
   llvmPackages,
   llvm_libtool,
-  ninja,
   ninja_1_11,
   patchesForVersion,
   perl,
@@ -94,12 +93,7 @@ let
   # Can reproduce using `nix --option cores 2 build -f . swift`.
   # Until we find out the exact cause, pin ninja to version 1.11.1.
   # Note: While upstream is pinned to a newer version of Ninja now, it still has this problem.
-  # TODO(@reckenrode): Make unconditional on staging after staging-next merge.
-  ninja' =
-    if lib.versions.majorMinor swift_release == "6.3" && stdenv.hostPlatform.isLinux then
-      ninja_1_11
-    else
-      ninja;
+  ninja = ninja_1_11;
 
   doCheck = false; # TODO: Implement tests per https://github.com/swiftlang/swift/blob/main/docs/Testing.md.
 
@@ -323,7 +317,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    ninja'
+    ninja
     perl # For pod2man
     python3
     swift
