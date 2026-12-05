From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtpms: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:44:12 +0000
Message-ID: <598015.patch.db7944744c7c@nixpkgs.nixlore.dev>
In-Reply-To: <598015@nixpkgs.nixlore.dev>
References: <598015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598015/commits/db7944744c7cc65701968234dfeb93ad904b5ac5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtpms/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index d0b6a1f2e0a2..5776681f505c 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -7,6 +7,7 @@
   autoreconfHook,
   openssl,
   perl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wCipOOr3LnLq1NqDtxw6hq0VTyniDwp18vBxyET/WGM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     (fetchpatch2 {
       url = "https://github.com/stefanberger/libtpms/commit/2d9b00c4e42677cd0a9b67344f4d873ddc409a21.patch?full_index=1";
@@ -47,10 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-tpm2"
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Library for software emulation of a Trusted Platform Module (TPM 1.2 and TPM 2.0)";
     homepage = "https://github.com/stefanberger/libtpms";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.baloo ];
+    pkgConfigModules = [ "libtpms" ];
   };
 })
