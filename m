From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hepmc3: modernize derivation
Date: Thu, 07 May 2026 22:13:56 +0000
Message-ID: <517825.patch.40bd7e817bd6@nixpkgs.nixlore.dev>
In-Reply-To: <517825@nixpkgs.nixlore.dev>
References: <517825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517825/commits/40bd7e817bd6c66020964e7ed0a4e3ff84cae7f4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hepmc3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hepmc3/package.nix b/pkgs/by-name/he/hepmc3/package.nix
index 489cf63c14f6..ef3ca3e59c1d 100644
--- a/pkgs/by-name/he/hepmc3/package.nix
+++ b/pkgs/by-name/he/hepmc3/package.nix
@@ -17,13 +17,13 @@ let
   root_py = if enablePython then root.override { python3 = python; } else root;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hepmc3";
   version = "3.3.1";
 
   src = fetchurl {
-    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC3-${version}.tar.gz";
-    sha256 = "sha256-CCQBYLDyjcMpOqTWHOZeLWfNWXrPb6ykOfLkZiX355M=";
+    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC3-${finalAttrs.version}.tar.gz";
+    hash = "sha256-CCQBYLDyjcMpOqTWHOZeLWfNWXrPb6ykOfLkZiX355M=";
   };
 
   nativeBuildInputs = [
@@ -69,4 +69,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
