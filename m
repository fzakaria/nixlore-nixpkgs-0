From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/76] openrct2: move installPhase logic to postInstall
Date: Thu, 27 Aug 2026 19:20:16 +0000
Message-ID: <557137.patch.67de46094a0b@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/67de46094a0b145fcc9e87c15a7d8864d2d0658e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 30 ++++++++++++++--------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 550dff248f59..af1ffbb60b22 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -199,21 +199,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    runHook preInstall
-    mkdir -p $out/{Applications,bin,share}
-    cp -R OpenRCT2.app $out/Applications/
-    makeBinaryWrapper $out/Applications/OpenRCT2.app/Contents/MacOS/openrct2 $out/bin/openrct2
-    cp openrct2-cli $out/bin/openrct2-cli
-    ln -s $out/Applications/OpenRCT2.app/Contents/Resources $out/share/openrct2
-    runHook postInstall
-  '';
-
-  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    wrapProgram $out/bin/openrct2 \
-      ${lib.optionalString (rct1Path != null) "--add-flags '--rct1-data-path=\"${rct1Path}\"'"} \
-      ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
-  '';
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/{Applications,bin,share}
+        cp -R OpenRCT2.app $out/Applications/
+        makeBinaryWrapper $out/Applications/OpenRCT2.app/Contents/MacOS/openrct2 $out/bin/openrct2
+        cp openrct2-cli $out/bin/openrct2-cli
+        ln -s $out/Applications/OpenRCT2.app/Contents/Resources $out/share/openrct2
+      ''
+    else
+      ''
+        wrapProgram $out/bin/openrct2 \
+          ${lib.optionalString (rct1Path != null) "--add-flags '--rct1-data-path=\"${rct1Path}\"'"} \
+          ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
+      '';
 
   meta = {
     description = "Open source re-implementation of RollerCoaster Tycoon 2";
