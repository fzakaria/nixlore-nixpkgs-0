From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/82] swiftPackages.swiftly: add swiftpmDepsUpdater to update-script
Date: Wed, 14 Oct 2026 12:58:26 +0000
Message-ID: <574002.patch.401ce8a8c613@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/401ce8a8c613d661a74b6119164cd9c88617aa6a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/by-name/sw/swiftly/package.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
index 4afebbb30b05..641701129e2c 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftly/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  _experimental-update-script-combinators,
   fetchFromGitHub,
   fetchSwiftPMDeps,
   gitUpdater,
@@ -8,6 +9,7 @@
   stdenv,
   swift,
   swiftpm,
+  swiftpmDepsUpdater,
   zlib,
 }:
 
@@ -46,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (gitUpdater { })
+    (swiftpmDepsUpdater { })
+  ];
 
   meta = {
     description = "Swift toolchain installer and manager";
