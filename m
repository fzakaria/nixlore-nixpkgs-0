From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fragment-mono: use installFonts
Date: Fri, 22 May 2026 22:49:31 +0000
Message-ID: <523184.patch.9cd4feedd5fc@nixpkgs.nixlore.dev>
In-Reply-To: <523184@nixpkgs.nixlore.dev>
References: <523184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523184/commits/9cd4feedd5fc5953751377a26cba8ddc54b7913e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fragment-mono/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/fragment-mono/package.nix b/pkgs/by-name/fr/fragment-mono/package.nix
index 6a860a27049f..90bb75ec2d4c 100644
--- a/pkgs/by-name/fr/fragment-mono/package.nix
+++ b/pkgs/by-name/fr/fragment-mono/package.nix
@@ -2,24 +2,24 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fragment-mono";
   version = "1.21";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchzip {
     url = "https://github.com/weiweihuanghuang/fragment-mono/releases/download/${finalAttrs.version}/fragment-mono-${finalAttrs.version}.zip";
     hash = "sha256-H5s4rYDN2d0J+zVRgBzg8vfZXCA/jjHrGBV8o8Dxutc=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 fonts/ttf/*.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/weiweihuanghuang/fragment-mono";
