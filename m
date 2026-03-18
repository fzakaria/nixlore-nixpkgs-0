From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] mfcj6510dwlpr: refactor
Date: Wed, 18 Mar 2026 01:21:49 +0000
Message-ID: <500886.patch.4c4fa70730fd@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/4c4fa70730fd0690d737bb1087f5b96712852140
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcj6510dwlpr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mf/mfcj6510dwlpr/package.nix b/pkgs/by-name/mf/mfcj6510dwlpr/package.nix
index 2d52e9d1d577..1132e6575199 100644
--- a/pkgs/by-name/mf/mfcj6510dwlpr/package.nix
+++ b/pkgs/by-name/mf/mfcj6510dwlpr/package.nix
@@ -22,13 +22,13 @@
 # Result:
 # The user can run brprintconf_mfcj6510dw in the shell.
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "mfcj6510dwlpr";
   version = "3.0.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006614/mfcj6510dwlpr-${version}.i386.deb";
-    sha256 = "1ccvx393pqavsgzd8igrzlin5jrsf01d3acyvwqd1d0yz5jgqy6d";
+    url = "https://download.brother.com/welcome/dlf006614/mfcj6510dwlpr-${finalAttrs.version}.i386.deb";
+    hash = "sha256-zXj8ZPketNAw356p0QJwOstiI/35RdT+01vhO9Lom7E=";
   };
 
   nativeBuildInputs = [
@@ -111,4 +111,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ ramkromberg ];
     platforms = with lib.platforms; linux;
   };
-}
+})
