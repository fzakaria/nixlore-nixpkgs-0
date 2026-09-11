From: "Clay Molitor" <ClayMolitor@Live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fish: rework cross-compilation with splicing
Date: Fri, 11 Sep 2026 20:26:29 +0000
Message-ID: <562388.patch.d966046d95c1@nixpkgs.nixlore.dev>
In-Reply-To: <562388@nixpkgs.nixlore.dev>
References: <562388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562388/commits/d966046d95c1472e0906eb9f3411f5ea04257dbb
X-GitHub-Login: molitorclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rely on splicing to resolve pcre2 to the build->build variant when
listed in depsBuildBuild; only the build->build C compiler needs an
explicit package set. Drop the manual CARGO_TARGET_<build>_RUSTFLAGS
override and the cross guard.

Assisted-by: Claude Code (Anthropic Claude Opus 4.7)
---
 pkgs/by-name/fi/fish/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 976a7f2fee31..dd8a9af7a3b8 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -165,10 +165,6 @@ stdenv.mkDerivation (finalAttrs: {
     CI = 1;
     # really skip them all https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
     FISH_CI_SAN = 1;
-  }
-  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-    "CARGO_TARGET_${stdenv.buildPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
-      "-L${buildPackages.pcre2.out}/lib";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -309,8 +305,10 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
   ];
 
-  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    buildPackages.pcre2
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+    pcre2
   ];
 
   cmakeFlags = [
