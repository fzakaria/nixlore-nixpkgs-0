From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] _3270font: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:07 +0000
Message-ID: <552408.patch.d0246394b9bc@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/d0246394b9bc3b3c1496ee6d9fd63ff42147a3a2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3270font/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/_3/_3270font/package.nix b/pkgs/by-name/_3/_3270font/package.nix
index c11e106136f4..98914ec58ce7 100644
--- a/pkgs/by-name/_3/_3270font/package.nix
+++ b/pkgs/by-name/_3/_3270font/package.nix
@@ -4,12 +4,12 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "3270font";
   version = "3.0.1";
 
   src = fetchzip {
-    url = "https://github.com/rbanffy/3270font/releases/download/v${version}/3270_fonts_d916271.zip";
+    url = "https://github.com/rbanffy/3270font/releases/download/v${finalAttrs.version}/3270_fonts_d916271.zip";
     sha256 = "sha256-Zi6Lp5+sqfjIaHmnaaemaw3i+hXq9mqIsK/81lTkwfM=";
     stripRoot = false;
   };
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "Monospaced font based on IBM 3270 terminals";
     homepage = "https://github.com/rbanffy/3270font";
-    changelog = "https://github.com/rbanffy/3270font/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/rbanffy/3270font/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = [
       lib.licenses.bsd3
       lib.licenses.ofl
@@ -40,4 +40,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
