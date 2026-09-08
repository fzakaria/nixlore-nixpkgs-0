From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-sans: use installFonts
Date: Tue, 08 Sep 2026 19:57:07 +0000
Message-ID: <561401.patch.5ba4877d9382@nixpkgs.nixlore.dev>
In-Reply-To: <561401@nixpkgs.nixlore.dev>
References: <561401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561401/commits/5ba4877d9382631bb6b26559ad7001e5641b29c9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-sans/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/open-sans/package.nix b/pkgs/by-name/op/open-sans/package.nix
index 03d1ef0001ea..2c76c42b6e9c 100644
--- a/pkgs/by-name/op/open-sans/package.nix
+++ b/pkgs/by-name/op/open-sans/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitLab,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -12,18 +13,11 @@ stdenvNoCC.mkDerivation {
     domain = "salsa.debian.org";
     owner = "fonts-team";
     repo = "fonts-open-sans";
-    rev = "debian/1.11-1";
+    tag = "debian/1.11-1";
     hash = "sha256-gkq5RPa83dND91q1hiA9Qokq1iA8gLQ8XvCNWe+e8Bw=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Open Sans fonts";
