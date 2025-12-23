From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chartdb: replace let with finalAttrs
Date: Tue, 23 Dec 2025 01:39:22 +0000
Message-ID: <473469.patch.d5b46bfdb487@nixpkgs.nixlore.dev>
In-Reply-To: <473469@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469/commits/d5b46bfdb487f89918470286c070fed9ebe17a9d
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chartdb/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
index 10fef9d1428d..c4712f568d36 100644
--- a/pkgs/by-name/ch/chartdb/package.nix
+++ b/pkgs/by-name/ch/chartdb/package.nix
@@ -4,17 +4,15 @@
   fetchFromGitHub,
   nodejs_24,
 }:
-let
-  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
-in
-buildNpmPackage {
+
+buildNpmPackage (finalAttrs: {
   pname = "chartdb";
-  inherit version;
+  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
 
   src = fetchFromGitHub {
     owner = "chartdb";
     repo = "chartdb";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-vRnxvX86K0Nm+h/jWN1YRJXknYsq3nBhpxRA12m9kfU=";
   };
 
@@ -45,4 +43,4 @@ buildNpmPackage {
     ];
     platforms = lib.platforms.all;
   };
-}
+})
