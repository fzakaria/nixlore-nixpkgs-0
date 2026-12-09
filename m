From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabios*: enable structuredAttrs, use tag
Date: Wed, 09 Dec 2026 21:50:45 +0000
Message-ID: <600036.patch.98277bf67244@nixpkgs.nixlore.dev>
In-Reply-To: <600036@nixpkgs.nixlore.dev>
References: <600036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600036/commits/98277bf67244438379ad3bf2b810d602df6509ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seabios/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seabios/package.nix b/pkgs/by-name/se/seabios/package.nix
index ce6fee05e8f1..8d8c40127073 100644
--- a/pkgs/by-name/se/seabios/package.nix
+++ b/pkgs/by-name/se/seabios/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchgit {
     url = "https://git.seabios.org/seabios.git";
-    rev = "rel-${finalAttrs.version}";
+    tag = "rel-${finalAttrs.version}";
     hash = "sha256-eDQpl8Mf30p9WRvsNW192ISfBnEtMCdsWjUbWMXWmWw=";
   };
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     # https://www.seabios.org/Build_overview#Distribution_builds
-    "EXTRAVERSION=\"-nixpkgs\""
+    "EXTRAVERSION=-nixpkgs"
   ];
 
   hardeningDisable = [
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     firmware = "${finalAttrs.finalPackage}/share/seabios/${biosfile}";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.seabios.org";
     description = "Open source implementation of a 16bit x86 BIOS";
