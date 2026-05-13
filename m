From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] ocamlPackages.lo: migrate to finalAttrs
Date: Wed, 13 May 2026 12:17:53 +0000
Message-ID: <519772.patch.1d9de6ec2096@nixpkgs.nixlore.dev>
In-Reply-To: <519772@nixpkgs.nixlore.dev>
References: <519772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519772/commits/1d9de6ec2096980f8b7fc20112e73ea1dbcadc2e
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
index f5ee5cfecc2d..3c5f33194cf8 100644
--- a/pkgs/development/ocaml-modules/lo/default.nix
+++ b/pkgs/development/ocaml-modules/lo/default.nix
@@ -7,7 +7,7 @@
   liblo,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "lo";
   version = "0.2.0";
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-lo";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "0mi8h6f6syxjkxz493l5c3l270pvxx33pz0k3v5465wqjsnppar2";
   };
 
@@ -36,4 +36,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ dandellion ];
   };
-}
+})
