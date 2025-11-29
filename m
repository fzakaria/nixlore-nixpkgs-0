From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cachix: build without docs
Date: Sat, 29 Nov 2025 12:42:31 +0000
Message-ID: <466253.patch.31c21ec53dda@nixpkgs.nixlore.dev>
In-Reply-To: <466253@nixpkgs.nixlore.dev>
References: <466253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466253/commits/31c21ec53ddaf8ab1302de602e2fa39efbb18bc3
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cachix/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cachix/package.nix b/pkgs/by-name/ca/cachix/package.nix
index dff824ded55c..b0f3203c5956 100644
--- a/pkgs/by-name/ca/cachix/package.nix
+++ b/pkgs/by-name/ca/cachix/package.nix
@@ -1,9 +1,13 @@
 {
   lib,
+  haskell,
   haskellPackages,
 }:
-(lib.getBin haskellPackages.cachix).overrideAttrs (old: {
-  meta = (old.meta or { }) // {
-    mainProgram = old.meta.mainProgram or "cachix";
-  };
-})
+let
+  inherit (haskell.lib) compose;
+in
+lib.pipe haskellPackages.cachix [
+  compose.justStaticExecutables
+  (compose.overrideCabal { mainProgram = "cachix"; })
+  lib.getBin
+]
