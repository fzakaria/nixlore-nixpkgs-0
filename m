From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weka: modernize the expression
Date: Sat, 24 Oct 2026 11:08:21 +0000
Message-ID: <578285.patch.790bbc769173@nixpkgs.nixlore.dev>
In-Reply-To: <578285@nixpkgs.nixlore.dev>
References: <578285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578285/commits/790bbc769173c6dddb28f931702f10b825a600ef
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace stdenv.mkDerivation rec with the finalAttrs pattern
- use jdk11, the current name behind the deprecated openjdk11 alias,
  and declare it in buildInputs as a runtime dependency (it was only
  interpolated before, never listed as a dependency)
- use the SRI hash attribute instead of the legacy sha256 spelling
- drop redundant -v flags and the stray semicolon in the icon loop
- use ImageMagick 7 syntax (magick, not deprecated magick convert)
- tidy the Linux-only weka-doc wrapper into a proper nested
  optionalString block

Built and launched (./result/bin/weka) on x86_64-linux. The JDK
"illegal reflective access" warning printed at start-up comes from
weka 3.9.6 itself on JDK 9+ and is warning-only; it is out of scope
here.

Assisted-by: opencode (qwen3.8-flash)
---
 pkgs/by-name/we/weka/package.nix | 33 ++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
index bc400fc5b37c..4e34709e3c67 100644
--- a/pkgs/by-name/we/weka/package.nix
+++ b/pkgs/by-name/we/weka/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  openjdk11,
+  jdk11,
   unzip,
   makeWrapper,
   makeDesktopItem,
@@ -12,13 +12,15 @@
   maxMemoryAllocationPool ? "1000M",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "weka";
   version = "3.9.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/weka/${lib.replaceStrings [ "." ] [ "-" ] "weka-${version}"}.zip";
-    sha256 = "sha256-8fVN4MXYqXNEmyVtXh1IrauHTBZWgWG8AvsGI5Y9Aj0=";
+    url = "mirror://sourceforge/weka/${
+      lib.replaceStrings [ "." ] [ "-" ] "weka-${finalAttrs.version}"
+    }.zip";
+    hash = "sha256-8fVN4MXYqXNEmyVtXh1IrauHTBZWgWG8AvsGI5Y9Aj0=";
   };
 
   nativeBuildInputs = [
@@ -28,24 +30,27 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
+  buildInputs = [ jdk11 ];
+
   # The -Xmx1000M comes suggested from their download page:
   # https://www.cs.waikato.ac.nz/ml/weka/downloading.html
   installPhase = ''
     runHook preInstall
 
-    mkdir -pv $out/share/weka
+    mkdir -p $out/share/weka
     mkdir -p $out/share/icons/hicolor
-    cp -Rv * $out/share/weka
+    cp -R * $out/share/weka
 
-    makeWrapper ${openjdk11}/bin/java $out/bin/weka \
+    makeWrapper ${jdk11}/bin/java $out/bin/weka \
       --add-flags "-Xmx${maxMemoryAllocationPool} -jar $out/share/weka/weka.jar"
 
-    makeWrapper ${openjdk11}/bin/java $out/bin/weka-java \
+    makeWrapper ${jdk11}/bin/java $out/bin/weka-java \
       --add-flags "-Xmx${maxMemoryAllocationPool} -cp $out/share/weka/weka.jar"
 
-    ${lib.optionalString stdenv.hostPlatform.isLinux "
-        makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/weka-doc --add-flags $out/share/weka/documentation.html
-    "}
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      makeWrapper ${xdg-utils}/bin/xdg-open $out/bin/weka-doc \
+        --add-flags $out/share/weka/documentation.html
+    ''}
 
     cat << EOF > $out/bin/weka-home
     #!${stdenv.shell}
@@ -57,8 +62,8 @@ stdenv.mkDerivation rec {
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
       mkdir -p $out/share/icons/hicolor/$size/apps
-      magick convert $out/share/weka/weka.gif -resize $size $out/share/icons/hicolor/$size/apps/weka.png
-    done;
+      magick $out/share/weka/weka.gif -resize $size $out/share/icons/hicolor/$size/apps/weka.png
+    done
 
     runHook postInstall
   '';
@@ -98,4 +103,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.mimame ];
     platforms = lib.platforms.unix;
   };
-}
+})
