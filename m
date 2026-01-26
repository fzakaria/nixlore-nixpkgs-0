From: "just-written" <just-written@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] marktext-tkaixiang: fixed linting and platform.
Date: Mon, 26 Jan 2026 18:21:08 +0000
Message-ID: <484102.patch.061f7068fedf@nixpkgs.nixlore.dev>
In-Reply-To: <484102@nixpkgs.nixlore.dev>
References: <484102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484102/commits/061f7068fedfe4000699513730d6baf2191256aa
X-GitHub-Login: just-written
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/marktext-tkaixiang/package.nix | 46 +++++++++----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ma/marktext-tkaixiang/package.nix b/pkgs/by-name/ma/marktext-tkaixiang/package.nix
index d07f8ca60ffa..b033cb90f6d6 100644
--- a/pkgs/by-name/ma/marktext-tkaixiang/package.nix
+++ b/pkgs/by-name/ma/marktext-tkaixiang/package.nix
@@ -57,11 +57,11 @@ buildNpmPackage rec {
     libxkbfile
   ];
 
-# Package lock in repo doesn't work
+  # Package lock in repo doesn't work
   postPatch = ''
-      rm package-lock.json
-      cp ${./package-lock.json} package-lock.json
-    '';
+    rm package-lock.json
+    cp ${./package-lock.json} package-lock.json
+  '';
 
   buildPhase = ''
     npm run build:linux -- --linux --dir \
@@ -69,32 +69,32 @@ buildNpmPackage rec {
       --config.electronVersion=${electron.version}
   '';
 
-installPhase = ''
-  mkdir -p $out/lib/marktext
-  cp -r dist/linux-unpacked/* $out/lib/marktext/
+  installPhase = ''
+      mkdir -p $out/lib/marktext
+      cp -r dist/linux-unpacked/* $out/lib/marktext/
 
-# Patch the process.resourcesPath
-  asar extract $out/lib/marktext/resources/app.asar patched-asar
-  sed -i \
-    "s#process\\.resourcesPath#'$out/lib/marktext/resources'#g" \
-    patched-asar/out/main/index.js
-  asar pack patched-asar $out/lib/marktext/resources/app.asar
+    # Patch the process.resourcesPath
+      asar extract $out/lib/marktext/resources/app.asar patched-asar
+      sed -i \
+        "s#process\\.resourcesPath#'$out/lib/marktext/resources'#g" \
+        patched-asar/out/main/index.js
+      asar pack patched-asar $out/lib/marktext/resources/app.asar
 
-  mkdir -p $out/bin
-  makeWrapper ${electron}/bin/electron $out/bin/marktext \
-    --add-flags "--app=$out/lib/marktext/resources/app.asar"\
-    --chdir $out/lib/marktext/resources \
+      mkdir -p $out/bin
+      makeWrapper ${electron}/bin/electron $out/bin/marktext \
+        --add-flags "--app=$out/lib/marktext/resources/app.asar"\
+        --chdir $out/lib/marktext/resources
 
-    install -Dm444 \
-        ${desktopItem}/share/applications/*.desktop \
-        $out/share/applications/marktext.desktop
-'';
+        install -Dm444 \
+            ${desktopItem}/share/applications/*.desktop \
+            $out/share/applications/marktext.desktop
+  '';
 
-    meta = with lib; {
+  meta = with lib; {
     description = "Modern Markdown Editor (fork by tkaixiang)";
     homepage = "https://github.com/Tkaixiang/marktext";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     mainProgram = "marktext";
   };
 }
