From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-wide: Use simpler syntax for loop values
Date: Thu, 15 Oct 2026 10:19:55 +0000
Message-ID: <574407.patch.23b60002aded@nixpkgs.nixlore.dev>
In-Reply-To: <574407@nixpkgs.nixlore.dev>
References: <574407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574407/commits/23b60002aded05db957375e8467b24e0a3590d48
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brace expansion is only necessary in more advanced cases, for example when
appending a string after each entry, as in `{foo,bar}-baz`.
---
 pkgs/by-name/am/amazon-ec2-utils/package.nix     | 2 +-
 pkgs/by-name/br/briar-desktop/package.nix        | 2 +-
 pkgs/by-name/ch/cheesecutter/package.nix         | 2 +-
 pkgs/by-name/fi/filius/package.nix               | 2 +-
 pkgs/by-name/g8/g810-led/package.nix             | 2 +-
 pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix | 2 +-
 pkgs/by-name/li/libdbusmenu/package.nix          | 2 +-
 pkgs/by-name/li/libindicator/package.nix         | 2 +-
 pkgs/by-name/pe/peazip/package.nix               | 2 +-
 pkgs/by-name/rc/rcu/package.nix                  | 2 +-
 pkgs/by-name/ti/timezonemap/package.nix          | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 211acaf1ef27..f0163f2dcbdf 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir $out
 
-    for file in {ebsnvme-id,ec2-metadata,ec2nvme-nsid,ec2udev-vbd}; do
+    for file in ebsnvme-id ec2-metadata ec2nvme-nsid ec2udev-vbd; do
       install -D -m 755 -t $out/bin "$file"
     done
 
diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index cd8431067551..58c04902e23d 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Replace the embedded Tor binary (which is in a Tar archive)
     # with one from Nixpkgs.
     cp ${briar-tor} ./tor
-    for arch in {aarch64,armhf,x86_64}; do
+    for arch in aarch64 armhf x86_64; do
       7z a tor_linux-$arch.zip tor
       7z a $out/lib/briar-desktop.jar tor_linux-$arch.zip
     done
diff --git a/pkgs/by-name/ch/cheesecutter/package.nix b/pkgs/by-name/ch/cheesecutter/package.nix
index fc363f829648..fabb319b0984 100644
--- a/pkgs/by-name/ch/cheesecutter/package.nix
+++ b/pkgs/by-name/ch/cheesecutter/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    for exe in {ccutter,ct2util}; do
+    for exe in ccutter ct2util; do
       install -D $exe $out/bin/$exe
     done
 
diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index 675d5dcd4fac..18d8d743a932 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -55,7 +55,7 @@ maven.buildMavenPackage rec {
   postInstall = ''
     install -Dm444 src/deb/application-filius-project.xml $out/share/mime/packages/application-filius-project.xml
 
-    for size in {32,64,96}; do
+    for size in 32 64 96; do
       install -Dm444 src/deb/icons/hicolor/"$size"x"$size"/apps/filius.png $out/share/icons/hicolor/"$size"x"$size"/apps/filius.png
       install -Dm444 src/deb/icons/hicolor/"$size"x"$size"/apps/filius.png $out/share/icons/hicolor/"$size"x"$size"/mimetypes/filius.png
     done
diff --git a/pkgs/by-name/g8/g810-led/package.nix b/pkgs/by-name/g8/g810-led/package.nix
index c626e7ad3eb5..7d5a6ae1f80e 100644
--- a/pkgs/by-name/g8/g810-led/package.nix
+++ b/pkgs/by-name/g8/g810-led/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -D bin/g810-led $out/bin/g810-led
 
     # See https://github.com/MatMoul/g810-led#compatible-keyboards-
-    for keyboard in {g213,g410,g413,g512,g513,g610,g815,g910,gpro}; do
+    for keyboard in g213 g410 g413 g512 g513 g610 g815 g910 gpro; do
       ln -s \./g810-led $out/bin/$keyboard-led
     done
 
diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
index c34197b81b9f..2abfa0ca284f 100644
--- a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
+++ b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    for f in {configure,ltmain.sh,m4/libtool.m4}; do
+    for f in configure ltmain.sh m4/libtool.m4; do
       substituteInPlace $f \
         --replace /usr/bin/file ${file}/bin/file
     done
diff --git a/pkgs/by-name/li/libdbusmenu/package.nix b/pkgs/by-name/li/libdbusmenu/package.nix
index 91b28c8bfb2b..a348619103a3 100644
--- a/pkgs/by-name/li/libdbusmenu/package.nix
+++ b/pkgs/by-name/li/libdbusmenu/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    for f in {configure,ltmain.sh,m4/libtool.m4}; do
+    for f in configure ltmain.sh m4/libtool.m4; do
       substituteInPlace $f \
         --replace /usr/bin/file ${file}/bin/file
     done
diff --git a/pkgs/by-name/li/libindicator/package.nix b/pkgs/by-name/li/libindicator/package.nix
index 014cb864676d..a64485600fc4 100644
--- a/pkgs/by-name/li/libindicator/package.nix
+++ b/pkgs/by-name/li/libindicator/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace configure \
       --replace 'LIBINDICATOR_LIBS+="$LIBM"' 'LIBINDICATOR_LIBS+=" $LIBM"'
-    for f in {build-aux/ltmain.sh,configure,m4/libtool.m4}; do
+    for f in build-aux/ltmain.sh configure m4/libtool.m4; do
       substituteInPlace $f\
         --replace /usr/bin/file ${file}/bin/file
     done
diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 7a3b72f888e0..b718eb41f263 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -D res/share/batch/freedesktop_integration/KDE-servicemenus/KDE3-konqueror/*.desktop -t $out/share/apps/konqueror/servicemenus
 
     # Install desktop entries's icons
-    for size in {48,256}; do
+    for size in 48 256; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
       mkdir $out/share/icons/hicolor/"$size"x"$size"/mimetypes
       mkdir $out/share/icons/hicolor/"$size"x"$size"/actions
diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 2d807edb31b4..1e8c9ff99184 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -138,7 +138,7 @@ python3Packages.buildPythonApplication rec {
     ln -s ${src}/icons/64x64/rcu-icon-64x64.svg $out/share/icons/hicolor/scalable/apps/rcu.svg
 
     mkdir -p $out/share/doc/rcu
-    for docfile in {COPYING,manual.pdf}; do
+    for docfile in COPYING manual.pdf; do
       ln -s ${src}/manual/$docfile $out/share/doc/rcu/$docfile
     done
 
diff --git a/pkgs/by-name/ti/timezonemap/package.nix b/pkgs/by-name/ti/timezonemap/package.nix
index b5746fadd4d0..34f9ba8c14ea 100644
--- a/pkgs/by-name/ti/timezonemap/package.nix
+++ b/pkgs/by-name/ti/timezonemap/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
   ];
 
   preConfigure = ''
-    for f in {configure,m4/libtool.m4}; do
+    for f in configure m4/libtool.m4; do
       substituteInPlace $f\
         --replace /usr/bin/file ${file}/bin/file
     done
