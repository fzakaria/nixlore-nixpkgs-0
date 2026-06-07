From: "0xSA7" <salehdiaaahmed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mononoki: refactor to use installFonts and finalAttrs
Date: Sun, 07 Jun 2026 07:17:55 +0000
Message-ID: <529044.patch.66669c6e813b@nixpkgs.nixlore.dev>
In-Reply-To: <529044@nixpkgs.nixlore.dev>
References: <529044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529044/commits/66669c6e813b05631dc8ce3ca6678604927b9548
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mononoki/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/mononoki/package.nix b/pkgs/by-name/mo/mononoki/package.nix
index d528cb79b2f7..0e8f72b31bca 100644
--- a/pkgs/by-name/mo/mononoki/package.nix
+++ b/pkgs/by-name/mo/mononoki/package.nix
@@ -2,26 +2,21 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
+
   pname = "mononoki";
   version = "1.6";
 
   src = fetchzip {
-    url = "https://github.com/madmalik/mononoki/releases/download/${version}/mononoki.zip";
+    url = "https://github.com/madmalik/mononoki/releases/download/${finalAttrs.version}/mononoki.zip";
     stripRoot = false;
     hash = "sha256-HQM9rzIJXLOScPEXZu0MzRlblLfbVVNJ+YvpONxXuwQ=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/mononoki
-    cp * $out/share/fonts/mononoki
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/madmalik/mononoki";
@@ -29,4 +24,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
-}
+})
