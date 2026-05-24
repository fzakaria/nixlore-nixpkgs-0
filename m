From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oldsindhi: modernize, cleanup
Date: Sun, 24 May 2026 20:13:11 +0000
Message-ID: <523749.patch.aaf15923a48b@nixpkgs.nixlore.dev>
In-Reply-To: <523749@nixpkgs.nixlore.dev>
References: <523749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523749/commits/aaf15923a48b4169e001c9635d2f48298489303c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/oldsindhi/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ol/oldsindhi/package.nix b/pkgs/by-name/ol/oldsindhi/package.nix
index 590451d8d6ad..d9c22e73536d 100644
--- a/pkgs/by-name/ol/oldsindhi/package.nix
+++ b/pkgs/by-name/ol/oldsindhi/package.nix
@@ -5,23 +5,19 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "oldsindhi";
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/MihailJP/${pname}/releases/download/v${version}/OldSindhi-${version}.tar.xz";
+    url = "https://github.com/MihailJP/oldsindhi/releases/download/v${finalAttrs.version}/OldSindhi-${finalAttrs.version}.tar.xz";
     hash = "sha256-jOcl+mo6CJ9Lnn3nAUiXXHCJssovVgLoPrbGxj4uzQs=";
   };
 
   nativeBuildInputs = [ installFonts ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/doc/${pname}-${version} README *.txt
-
-    runHook postInstall
+  postInstall = ''
+    install -m444 -Dt $out/share/doc/${finalAttrs.pname}-${finalAttrs.version} README *.txt
   '';
 
   meta = {
@@ -34,4 +30,4 @@ stdenvNoCC.mkDerivation rec {
     ];
     platforms = lib.platforms.all;
   };
-}
+})
