From: "Jose Garcia" <501jag3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utpm: use libgit2 over vendored version
Date: Wed, 07 Oct 2026 01:04:04 +0000
Message-ID: <571123.patch.668e4550eeb8@nixpkgs.nixlore.dev>
In-Reply-To: <571123@nixpkgs.nixlore.dev>
References: <571123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571123/commits/668e4550eeb87de7b57fb89eb6f000ea2ad993df
X-GitHub-Login: Joseg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utpm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 8524b5ab1f14..958ec5582adb 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   buildPackages,
   installShellFiles,
+  libgit2,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "utpm";
@@ -23,8 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSSL_NO_VENDOR = 1;
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   buildInputs = [
     openssl
+    libgit2
   ];
   nativeBuildInputs = [
     pkg-config
