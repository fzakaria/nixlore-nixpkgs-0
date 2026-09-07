From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proggyfonts: use installFonts
Date: Mon, 07 Sep 2026 06:02:32 +0000
Message-ID: <560778.patch.2b9e066026eb@nixpkgs.nixlore.dev>
In-Reply-To: <560778@nixpkgs.nixlore.dev>
References: <560778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560778/commits/2b9e066026eb34a616f620c2ff19bd02d6925284
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proggyfonts/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/proggyfonts/package.nix b/pkgs/by-name/pr/proggyfonts/package.nix
index 9f9d3653e482..67ca358e5e99 100644
--- a/pkgs/by-name/pr/proggyfonts/package.nix
+++ b/pkgs/by-name/pr/proggyfonts/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   mkfontscale,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,29 +15,30 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SsLzZdR5icVJNbr5rcCPbagPPtWghbqs2Jxmrtufsa4=";
   };
 
-  nativeBuildInputs = [ mkfontscale ];
+  nativeBuildInputs = [
+    mkfontscale
+    installFonts
+  ];
 
   dontConfigure = true;
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+  preInstall = ''
+    rm Speedy.pcf # duplicated as Speedy11.pcf
 
     # compress pcf fonts
-    mkdir -p $out/share/fonts/misc
-    rm Speedy.pcf # duplicated as Speedy11.pcf
     for f in *.pcf; do
-      gzip -n -9 -c "$f" > $out/share/fonts/misc/"$f".gz
+      gzip -n -9 -c "$f" > "$f".gz
     done
 
-    install -D -m 644 *.bdf -t "$out/share/fonts/misc"
-    install -D -m 644 *.ttf -t "$out/share/fonts/truetype"
+    rm *.pcf
+  '';
+
+  postInstall = ''
     install -D -m 644 Licence.txt -t "$out/share/doc/$name"
 
     mkfontscale "$out/share/fonts/truetype"
     mkfontdir   "$out/share/fonts/misc"
-
-    runHook postInstall
   '';
 
   meta = {
