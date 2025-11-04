From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Tue, 04 Nov 2025 23:02:34 +0000
Message-ID: <458083.c3488311020@nixpkgs.nixlore.dev>
In-Reply-To: <458083@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#issuecomment-3488311020
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar fixed and tested on x8664linux and aarch64darwin after your changes. 5428259 points to your changes
Why does .#tuxguitar build when tuxguitar.passthru.mavenDeps is failing
```diff
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index f61e034c8a28..07d1326a0bfb 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     # macOS: The build creates tuxguitar-VERSION-macosx-swt-cocoa.app directly
     # This directory name already ends with .app and IS the app bundle
     mkdir -p $out/Applications
-    cp -r tuxguitar-*-macosx-swt-cocoa.app $out/Applications/TuxGuitar.app
+    cp -r target/tuxguitar-*-macosx-swt-cocoa.app $out/Applications/TuxGuitar.app
 
     # Fix the launch script to use the Nix JRE instead of bundled JRE
     substituteInPlace $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh \
@@ -114,13 +114,17 @@ stdenv.mkDerivation (finalAttrs: {
     # Ensure the main executable has execute permissions
     chmod +x $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh
 
-    # Create command-line wrapper
+    # Create command-line wrapper script
     mkdir -p $out/bin
-    ln -s $out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh $out/bin/tuxguitar
+    cat > $out/bin/tuxguitar <<EOF
+    #!/bin/sh
+    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
+    EOF
+    chmod +x $out/bin/tuxguitar
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # Linux: Install traditional layout
-    TUXGUITAR_DIR=$(ls -d tuxguitar-* | head -n 1)
+    TUXGUITAR_DIR=$(ls -d target/tuxguitar-* | head -n 1)
     mkdir -p $out/bin
     cp -r $TUXGUITAR_DIR/dist $out/
     cp -r $TUXGUITAR_DIR/lib $out/
@@ -136,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/tuxguitar ${lib.concatStringsSep " " finalAttrs.finalPackage.passthru.wrapperArgs}
   '';
 
```
