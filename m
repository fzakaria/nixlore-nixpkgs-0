From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wqy_zenhei: use installFonts
Date: Sun, 24 May 2026 20:55:13 +0000
Message-ID: <523776.patch.34650ea46eea@nixpkgs.nixlore.dev>
In-Reply-To: <523776@nixpkgs.nixlore.dev>
References: <523776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523776/commits/34650ea46eea5473975890c3c77cd5371ca9031f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wq/wqy_zenhei/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wq/wqy_zenhei/package.nix b/pkgs/by-name/wq/wqy_zenhei/package.nix
index 18828c63561c..32fdc285e8c5 100644
--- a/pkgs/by-name/wq/wqy_zenhei/package.nix
+++ b/pkgs/by-name/wq/wqy_zenhei/package.nix
@@ -2,22 +2,24 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wqy-zenhei";
   version = "0.9.45";
 
   src = fetchurl {
-    url = "mirror://sourceforge/wqy/wqy-zenhei-${version}.tar.gz";
+    url = "mirror://sourceforge/wqy/wqy-zenhei-${finalAttrs.version}.tar.gz";
     hash = "sha256-5LfjBkdb+UJ9F1dXjw5FKJMMhMROqj8WfUxC8RDuddY=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -Dm644 *.ttc -t $out/share/fonts/
+  dontBuild = true;
 
+  installPhase = ''
+    runHook preInstall
     runHook postInstall
   '';
 
@@ -28,4 +30,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ lib.maintainers.pkmx ];
     platforms = lib.platforms.all;
   };
-}
+})
