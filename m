From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] terracotta: enable on darwin
Date: Tue, 28 Oct 2025 16:53:32 +0000
Message-ID: <456495.patch.a305f6fd10e9@nixpkgs.nixlore.dev>
In-Reply-To: <456495@nixpkgs.nixlore.dev>
References: <456495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456495/commits/a305f6fd10e9e887d5e784aec348fc02a7de2253
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terracotta/package.nix | 44 ++++++++++++++++++++------
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index 41f54ed3e50f..4fc74ee015e3 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   easytier,
@@ -39,6 +40,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     ln -s ${./Cargo.lock} Cargo.lock
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    daemon_plist="$out/Library/LaunchAgents/org.nixos.terracotta.daemon.plist"
+    substituteInPlace src/main.rs \
+      --replace-fail '/Library/LaunchAgents/net.burningtnt.terracotta.daemon.plist' "$daemon_plist"
   '';
 
   nativeBuildInputs = [ imagemagick ];
@@ -52,16 +58,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
     TERRACOTTA_VERSION = finalAttrs.version;
   };
 
-  postInstall = ''
-    install -Dm0644 build/linux/terracotta.desktop -t $out/share/applications
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm0644 build/linux/terracotta.desktop -t $out/share/applications
 
-    for n in 16 32 48 64 96 128 256
-    do
-      size=$n"x"$n
-      mkdir -p $out/share/icons/hicolor/$size/apps
-      magick build/linux/icon.png -resize $size $out/share/icons/hicolor/$size/apps/terracotta.png
-    done
-  '';
+      for n in 16 32 48 64 96 128 256
+      do
+        size=$n"x"$n
+        mkdir -p $out/share/icons/hicolor/$size/apps
+        magick build/linux/icon.png -resize $size $out/share/icons/hicolor/$size/apps/terracotta.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/{Library/LaunchAgents,Applications}
+
+      cp -r build/macos/terracotta.app $out/Applications/
+      ln -sr $out/bin/terracotta $out/Applications/terracotta.app/Contents/MacOS/terracotta
+
+      cat > "$daemon_plist" <<EOF
+      ${lib.generators.toPlist { escape = true; } {
+        Label = "org.nixos.terracotta.daemon";
+        ProgramArguments = [
+          "@TERRACOTTA_BIN@"
+          "--daemon"
+        ];
+        KeepAlive = true;
+      }}
+      EOF
+      substituteInPlace "$daemon_plist" \
+        --replace-fail '@TERRACOTTA_BIN@' "$out/bin/terracotta"
+    '';
 
   meta = {
     description = "Terracotta provides out-of-the-box multiplayer support for Minecraft";
