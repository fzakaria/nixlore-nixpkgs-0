From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] dotnet/wrapper.nix: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:39 +0000
Message-ID: <557896.patch.33b37373bbca@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/33b37373bbcadf7ba487efd30a0519a58b4991a5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/development/compilers/dotnet/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index b81cc38e28df..9aad807a4d0e 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -12,7 +12,7 @@
   installShellFiles,
   callPackage,
   zlib,
-  swiftPackages,
+  swift,
   icu,
   lndir,
   replaceVars,
@@ -226,13 +226,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
               aot = mkConsoleTest {
                 name = "aot";
-                stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
+                inherit stdenv;
                 usePackageSource = true;
                 buildInputs = [
                   zlib
                 ]
                 ++ lib.optionals stdenv.hostPlatform.isDarwin [
-                  swiftPackages.swift
+                  swift
                   darwin.ICU
                 ];
                 build = ''
