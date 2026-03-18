From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] mfcl2700dnlpr: refactor
Date: Wed, 18 Mar 2026 01:21:50 +0000
Message-ID: <500886.patch.79f6384568e6@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/79f6384568e6bc5bb7a06a5bd134942b0fd00410
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcl2700dnlpr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mf/mfcl2700dnlpr/package.nix b/pkgs/by-name/mf/mfcl2700dnlpr/package.nix
index a7a3b26000d4..39217cdb2fdc 100644
--- a/pkgs/by-name/mf/mfcl2700dnlpr/package.nix
+++ b/pkgs/by-name/mf/mfcl2700dnlpr/package.nix
@@ -4,13 +4,13 @@
   pkgsi686Linux,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "mfcl2700dnlpr";
   version = "3.2.0-1";
 
   src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf102085/${pname}-${version}.i386.deb";
-    sha256 = "170qdzxlqikzvv2wphvfb37m19mn13az4aj88md87ka3rl5knk4m";
+    url = "https://download.brother.com/welcome/dlf102085/mfcl2700dnlpr-${finalAttrs.version}.i386.deb";
+    hash = "sha256-lUw7C81DzYNaRUgq8tUItqZQz1huw8vF3n9GTPtvGJw=";
   };
 
   nativeBuildInputs = [
@@ -55,4 +55,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.tv ];
     platforms = [ "i686-linux" ];
   };
-}
+})
