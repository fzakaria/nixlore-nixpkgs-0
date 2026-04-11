From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] netlify-cli: switch to layers.stdenvMkDerivation
Date: Sat, 11 Apr 2026 15:42:11 +0000
Message-ID: <509008.patch.0320b0c75fe0@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/0320b0c75fe0603ca31a9c322c6046b1826ce411
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the existing netlify-cli canary off the minimal `layers.derivation`
onto the full `layers.stdenvMkDerivation` so it exercises the
mkPackage-native implementation of env extraction, cmakeFlags/mesonFlags,
NIX_MAIN_PROGRAM injection, and env validation end-to-end against a
real package, not just the regression test suite.

The drvPath shifts because the derivation now picks up `cmakeFlags`,
`mesonFlags`, and `NIX_MAIN_PROGRAM = "netlify"` (from
`meta.mainProgram`), which are the exact additions
`stdenv.mkDerivation` applies to its attrs and which
`layers.derivation` deliberately does not. The build itself still
produces a working netlify-cli, verified by `nix-build -A netlify-cli`.
---
 pkgs/by-name/ne/netlify-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index 4bc0db0d8c95..60c6791c8fdb 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -13,7 +13,7 @@ mkPackage (
     ...
   }:
   [
-    (layers.derivation { inherit stdenv; })
+    (layers.stdenvMkDerivation { inherit stdenv; })
     (this: old: {
       name = "netlify-cli";
       version = "23.15.0";
