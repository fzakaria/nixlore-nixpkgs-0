From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fetchgit: adjust format for sparseCheckout default
Date: Sat, 15 Nov 2025 20:10:21 +0000
Message-ID: <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
In-Reply-To: <462032@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032/commits/ea1e4d73d84b48c188c1c315411830ea53f48482
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 pkgs/build-support/fetchgit/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 6c5abd592e55..7a8f689df439 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -148,7 +148,11 @@ lib.makeOverridable (
           inherit outputHash outputHashAlgo;
           outputHashMode = "recursive";
 
-          sparseCheckout = lib.defaultTo (lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir) sparseCheckout;
+          sparseCheckout =
+            let
+              default = lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir;
+            in
+            lib.defaultTo default sparseCheckout;
           sparseCheckoutText =
             # Changed to throw on 2023-06-04
             assert (
