From: "Clay Molitor" <ClayMolitor@Live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fish: fix cross-compilation
Date: Fri, 11 Sep 2026 20:26:28 +0000
Message-ID: <562388.patch.38fb85d001d7@nixpkgs.nixlore.dev>
In-Reply-To: <562388@nixpkgs.nixlore.dev>
References: <562388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562388/commits/38fb85d001d702ab87b769ca09136a2586f3337f
X-GitHub-Login: molitorclay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish 4.x's cargo workspace includes `xtask`, a build-platform helper
whose transitive dep graph reaches pcre2-sys. Under cross, cargo
links it against the target's libpcre2 (from NIX_LDFLAGS) with the
build-platform ld, which rejects the incompatible .so.

Add build-platform pcre2 to depsBuildBuild and set the matching
CARGO_TARGET_<build>_RUSTFLAGS. Guarded on cross; native unchanged.

Fixes #546020

Assisted-by: Claude Code (Anthropic Claude Opus 4.7)
---
 pkgs/by-name/fi/fish/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 7db954cf9bc3..976a7f2fee31 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -165,6 +165,10 @@ stdenv.mkDerivation (finalAttrs: {
     CI = 1;
     # really skip them all https://github.com/fish-shell/fish-shell/issues/12253#issuecomment-3707996020
     FISH_CI_SAN = 1;
+  }
+  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+    "CARGO_TARGET_${stdenv.buildPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" =
+      "-L${buildPackages.pcre2.out}/lib";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -305,6 +309,10 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
   ];
 
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.pcre2
+  ];
+
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "${placeholder "doc"}/share/doc/fish")
     (lib.cmakeFeature "Rust_CARGO_TARGET" stdenv.hostPlatform.rust.rustcTarget)
