From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivliostyle: prune deps before install
Date: Fri, 23 Oct 2026 04:07:11 +0000
Message-ID: <577655.patch.9f599db8ea11@nixpkgs.nixlore.dev>
In-Reply-To: <577655@nixpkgs.nixlore.dev>
References: <577655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577655/commits/9f599db8ea11ccddd8da4cdaf55c254a9e4ba444
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~220mb on installation
---
 pkgs/by-name/vi/vivliostyle/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
index d2be7d205052..6d0ad9fd7e52 100644
--- a/pkgs/by-name/vi/vivliostyle/package.nix
+++ b/pkgs/by-name/vi/vivliostyle/package.nix
@@ -58,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
     "production"
   ];
 
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -69,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     chmod +x $out/lib/dist/cli.js
-    patchShebangs $out/usr/lib/dist/cli.js
+    patchShebangs $out/lib/dist/cli.js
 
     makeWrapper $out/lib/dist/cli.js $out/bin/vivliostyle \
       --prefix PATH : ${lib.makeBinPath [ nodejs ]} \
