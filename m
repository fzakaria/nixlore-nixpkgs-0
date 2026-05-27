From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/43] ats2: switch to finalAttrs pattern
Date: Wed, 27 May 2026 14:53:35 +0000
Message-ID: <524874.patch.56736164edf8@nixpkgs.nixlore.dev>
In-Reply-To: <524874@nixpkgs.nixlore.dev>
References: <524874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524874/commits/56736164edf8610a5cee93db129e4fc4a0c1a1c8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/ats2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
index ea804a173894..40fb2f31975c 100644
--- a/pkgs/by-name/at/ats2/package.nix
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -28,12 +28,12 @@ let
   '';
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ats2";
   version = versionPkg;
 
   src = fetchurl {
-    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-gmp-${version}.tgz";
+    url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-gmp-${finalAttrs.version}.tgz";
     hash = "sha256-UWgDjFojPBYgykrCrJyYvVWY+Gc5d4aRGjTWjc528AM=";
   };
 
@@ -80,4 +80,4 @@ stdenv.mkDerivation rec {
       bbarker
     ];
   };
-}
+})
