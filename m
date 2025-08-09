From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] owi: move to ocaml 5.3
Date: Sat, 09 Aug 2025 17:05:07 +0000
Message-ID: <432308.patch.59de190a5bd1@nixpkgs.nixlore.dev>
In-Reply-To: <432308@nixpkgs.nixlore.dev>
References: <432308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432308/commits/59de190a5bd1880c07256c0dcbdc7724378bbb2e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that stdcompat supports ocaml 5.3, we can switch owi to using it as
well.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ow/owi/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index d1e52452ccac..ab2400273c32 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  ocaml-ng,
+  ocamlPackages,
   fetchFromGitHub,
   llvmPackages,
   rustc,
@@ -10,9 +10,6 @@
   nixosTests,
 }:
 
-let
-  ocamlPackages = ocaml-ng.ocamlPackages_5_2;
-in
 ocamlPackages.buildDunePackage rec {
   pname = "owi";
   version = "0.2-unstable-2025-07-23";
