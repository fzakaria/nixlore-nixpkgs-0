From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inter-nerdfont: build from inter and patch all glyph sets
Date: Mon, 26 Oct 2026 05:59:37 +0000
Message-ID: <579096.patch.55b84054fb67@nixpkgs.nixlore.dev>
In-Reply-To: <579096@nixpkgs.nixlore.dev>
References: <579096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579096/commits/55b84054fb67f08f87599fc1610d2cc11af17b84
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter-nerdfont/package.nix | 31 ++++++++--------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
index b6fe0cbe9237..9a4d5761def0 100644
--- a/pkgs/by-name/in/inter-nerdfont/package.nix
+++ b/pkgs/by-name/in/inter-nerdfont/package.nix
@@ -1,39 +1,30 @@
 {
+  installFonts,
+  inter,
   lib,
-  fontforge,
   nerd-font-patcher,
   stdenvNoCC,
-  fetchzip,
 }:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "inter-nerdfont";
-  version = "4.1";
+  inherit (inter) version;
 
-  src = fetchzip {
-    url = "https://github.com/rsms/inter/releases/download/v${finalAttrs.version}/Inter-${finalAttrs.version}.zip";
-    stripRoot = false;
-    hash = "sha256-5vdKKvHAeZi6igrfpbOdhZlDX2/5+UvzlnCQV6DdqoQ=";
-  };
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
 
   nativeBuildInputs = [
-    fontforge
+    installFonts
     nerd-font-patcher
   ];
 
   buildPhase = ''
     runHook preBuild
-    nerd-font-patcher Inter.ttc
+    nerd-font-patcher --quiet --complete --careful ${inter}/share/fonts/truetype/Inter.ttc
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 'Inter Nerd Font.ttc' $out/share/fonts/truetype/InterNerdFont.ttc
-    cp *.ttf $out/share/fonts/truetype
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://gitlab.com/mid_os/inter-nerdfont";
     description = "NerdFont patch of the Inter font";
@@ -41,4 +32,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.midischwarz12 ];
   };
-})
+}
