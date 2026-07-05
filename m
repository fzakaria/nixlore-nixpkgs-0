From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: use ThinLTO and 16 codegen units on aarch64
Date: Sun, 05 Jul 2026 08:49:45 +0000
Message-ID: <538609.patch.a8845fe8ed8d@nixpkgs.nixlore.dev>
In-Reply-To: <538609@nixpkgs.nixlore.dev>
References: <538609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538609/commits/a8845fe8ed8d843a40d2c306f67ed6d25bd405b4
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra aarch64 builders time out compiling the stalwart server with the
upstream cargo release profile (fat LTO + codegen-units = 1). Switch to
ThinLTO and 16 codegen units on aarch64 to retain most of the release
optimization while making the final link step tractable for the builder.

If ThinLTO still misses Hydra's 2h30 timeout, the follow-up is either
CARGO_PROFILE_RELEASE_LTO = "false" or a meta.timeout bump.
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 608ae1d9a6ab..fe7b46d44f01 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -77,7 +77,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
       {
         JEMALLOC_SYS_WITH_LG_PAGE = 16;
-      };
+      }
+  // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+  };
 
   depsBuildBuild = [
     pkg-config
