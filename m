From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocket-id: 1.6.4 -> 1.7.0
Date: Mon, 11 Aug 2025 21:48:00 +0000
Message-ID: <432938.patch.da3f8098eeb9@nixpkgs.nixlore.dev>
In-Reply-To: <432938@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938/commits/da3f8098eeb98702d20e5b4d3e7747e169c0b90c
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 43284cb575b5..84275171c72f 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  stdenv,
+  stdenvNoCC,
   nodejs,
   pnpm_10,
   nixosTests,
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     mv $out/bin/cmd $out/bin/pocket-id
   '';
 
-  frontend = stdenv.mkDerivation {
+  frontend = stdenvNoCC.mkDerivation {
     pname = "pocket-id-frontend";
     inherit (finalAttrs) version src;
 
