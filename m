From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baekmuk-ttf: use installFonts
Date: Tue, 08 Sep 2026 18:36:05 +0000
Message-ID: <561366.patch.8627de645877@nixpkgs.nixlore.dev>
In-Reply-To: <561366@nixpkgs.nixlore.dev>
References: <561366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561366/commits/8627de645877410b7196b1bdb34adb4336c1eafe
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baekmuk-ttf/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/baekmuk-ttf/package.nix b/pkgs/by-name/ba/baekmuk-ttf/package.nix
index 7726a772f916..64d918686179 100644
--- a/pkgs/by-name/ba/baekmuk-ttf/package.nix
+++ b/pkgs/by-name/ba/baekmuk-ttf/package.nix
@@ -2,29 +2,31 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "baekmuk-ttf";
   version = "2.2";
 
   src = fetchurl {
-    url = "http://kldp.net/baekmuk/release/865-${pname}-${version}.tar.gz";
+    url = "http://kldp.net/baekmuk/release/865-baekmuk-ttf-${finalAttrs.version}.tar.gz";
     hash = "sha256-CKt9/7VdWIfMlCzjcPXjO3VqVfu06vC5DyRAcOjVGII=";
   };
 
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts        ttf/*.ttf
-    install -m444 -Dt $out/share/doc/${pname}-${version}  COPYRIGHT*
+    install -m444 -Dt $out/share/doc/baekmuk-ttf-${finalAttrs.version}  COPYRIGHT*
 
     runHook postInstall
   '';
 
+  nativeBuildInputs = [ installFonts ];
+
   meta = {
     description = "Korean font";
     homepage = "http://kldp.net/projects/baekmuk/";
     license = lib.licenses.baekmuk;
   };
-}
+})
