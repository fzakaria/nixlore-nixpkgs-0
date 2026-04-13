From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiri: fix mainProgram on non-darwin
Date: Mon, 13 Apr 2026 21:45:29 +0000
Message-ID: <509743.patch.36bddcd1a5dc@nixpkgs.nixlore.dev>
In-Reply-To: <509743@nixpkgs.nixlore.dev>
References: <509743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509743/commits/36bddcd1a5dcb2eea9e0731fd88138a4edd3147d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary was still called `Chiri` on non-darwin platforms, so it needs
to be renamed to `chiri` so that `nix run nixpkgs#chiri` runs without
warnings from nix.
---
 pkgs/by-name/ch/chiri/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index 335ab3719767..fdb6d7adc99e 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -88,10 +88,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm build
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin
-    makeWrapper "$out/Applications/Chiri.app/Contents/MacOS/chiri" "$out/bin/chiri"
-  '';
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/bin
+        makeWrapper "$out/Applications/Chiri.app/Contents/MacOS/chiri" "$out/bin/chiri"
+      ''
+    else
+      ''
+        mv $out/bin/Chiri $out/bin/chiri
+        substituteInPlace $out/share/applications/Chiri.desktop \
+          --replace-fail "Exec=Chiri" "Exec=chiri"
+      '';
 
   doCheck = false;
 
