From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hmcl: enable on darwin
Date: Fri, 31 Oct 2025 15:57:51 +0000
Message-ID: <457286.patch.f67129e8370e@nixpkgs.nixlore.dev>
In-Reply-To: <457286@nixpkgs.nixlore.dev>
References: <457286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457286/commits/f67129e8370e70c69619968620f6c8fe3da4611f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...terracotta-existence-check-on-darwin.patch | 27 +++++++++++++
 pkgs/by-name/hm/hmcl/package.nix              | 38 +++++++++++++++----
 2 files changed, 58 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch

diff --git a/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch b/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch
new file mode 100644
index 000000000000..1df97fffc3d0
--- /dev/null
+++ b/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch
@@ -0,0 +1,27 @@
+From bcf95a23380424f2ca82649d93e9e0bdf8274b74 Mon Sep 17 00:00:00 2001
+From: Moraxyc <i@qaq.li>
+Date: Fri, 31 Oct 2025 14:23:54 +0800
+Subject: [PATCH 3/3] nix: skip terracotta existence check on darwin
+
+---
+ .../org/jackhuang/hmcl/terracotta/provider/MacOSProvider.java | 4 ----
+ 1 file changed, 4 deletions(-)
+
+diff --git a/HMCL/src/main/java/org/jackhuang/hmcl/terracotta/provider/MacOSProvider.java b/HMCL/src/main/java/org/jackhuang/hmcl/terracotta/provider/MacOSProvider.java
+index 00626f8b6..59125962d 100644
+--- a/HMCL/src/main/java/org/jackhuang/hmcl/terracotta/provider/MacOSProvider.java
++++ b/HMCL/src/main/java/org/jackhuang/hmcl/terracotta/provider/MacOSProvider.java
+@@ -45,10 +45,6 @@ public final class MacOSProvider implements ITerracottaProvider {
+     public Status status() throws IOException {
+         assert binary != null;
+ 
+-        if (!Files.exists(Path.of("/Applications/terracotta.app"))) {
+-            return Status.NOT_EXIST;
+-        }
+-
+         return binary.status();
+     }
+ 
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index a59a2eb43512..b5fb4f0aa460 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -15,6 +15,7 @@
   desktopToDarwinBundle,
   imagemagick,
   callPackage,
+  runtimeShell,
 
   jdk,
   jdk17,
@@ -79,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-nix-do-not-output-timestamp.patch
     # Do not download binary file
     (replaceVars ./0002-nix-use-terracotta-from-nix.patch { TERRACOTTA_BIN = lib.getExe terracotta; })
+    # Skip terracotta existence check on darwin
+    ./0003-nix-skip-terracotta-existence-check-on-darwin.patch
   ];
 
   postPatch = ''
@@ -99,6 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
       comment = finalAttrs.meta.description;
       desktopName = "HMCL";
       categories = [ "Game" ];
+      extraConfig = {
+        X-macOS-Exec = "hmcl-start.sh";
+      };
     })
   ];
 
@@ -137,16 +143,34 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/{bin,lib/hmcl}
     cp HMCL/build/libs/HMCL-${finalAttrs.version}.jar $out/lib/hmcl/hmcl.jar
 
-    for n in 16 32 48 64 96 128 256
-    do
-      size=$n"x"$n
-      mkdir -p $out/share/icons/hicolor/$size/apps
-      magick HMCL/src/main/resources/assets/img/icon@8x.png -resize $size $out/share/icons/hicolor/$size/apps/hmcl.png
-    done
-
     runHook postInstall
   '';
 
+  preFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      for n in 16 32 48 64 96 128 256
+      do
+        size=$n"x"$n
+        mkdir -p $out/share/icons/hicolor/$size/apps
+        magick HMCL/src/main/resources/assets/img/icon@8x.png -resize $size $out/share/icons/hicolor/$size/apps/hmcl.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir $out/share/icons/hicolor/512x512/apps/ -p
+      cp HMCL/src/main/resources/assets/img/icon-mac.png $out/share/icons/hicolor/512x512/apps/hmcl.png
+
+      cat >> $out/bin/hmcl-start.sh << 'EOF'
+      #!${runtimeShell}
+      if [[ $PWD = "/" ]]; then
+        cd $HOME
+      fi
+      exec ${placeholder "out"}/bin/hmcl "$@"
+      EOF
+      chmod +x $out/bin/hmcl-start.sh
+
+      convertDesktopFile $out/share/applications/HMCL.desktop
+    '';
+
   fixupPhase =
     let
       runtimeLibs = [
