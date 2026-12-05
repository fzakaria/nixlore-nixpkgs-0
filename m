From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:57:25 +0000
Message-ID: <598022.patch.09157d3100e7@nixpkgs.nixlore.dev>
In-Reply-To: <598022@nixpkgs.nixlore.dev>
References: <598022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598022/commits/09157d3100e751fed27afe3269ff2080e8dcf994
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 2fbaf40bf543..3a4692ebbfc1 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -11,6 +11,7 @@
   popt,
   nixosTests,
   libargon2,
+  testers,
   withInternalArgon2 ? false,
 
   # Programs enabled by default upstream are implicitly enabled unless
@@ -53,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     # O_DIRECT is filesystem dependent and fails in a sandbox (on tmpfs)
     # and on several filesystem types (btrfs, zfs) without sandboxing.
     # Remove it, see discussion in #46151
-    substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
+    substituteInPlace tests/unit-utils-io.c --replace-fail "| O_DIRECT" ""
   '';
 
   env = lib.optionalAttrs (stdenv.cc.isGNU && !stdenv.hostPlatform.isStatic) {
@@ -90,6 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!withInternalArgon2) libargon2;
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   # The test [7] header backup in compat-test fails with a mysterious
@@ -104,9 +107,12 @@ stdenv.mkDerivation (finalAttrs: {
           lib.filterAttrs (name: _value: lib.hasPrefix "luks" name) nixosTests.installer
         )
       );
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.com/cryptsetup/cryptsetup/";
     description = "LUKS for dm-crypt";
@@ -118,5 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; linux;
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "cryptsetup_project" finalAttrs.version;
+    pkgConfigModules = [ "libcryptsetup" ];
   };
 })
