From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] gutenprint-bin: move to by-name
Date: Thu, 21 Aug 2025 16:51:19 +0000
Message-ID: <435614.patch.abf4e3a84661@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/abf4e3a84661392ac37d84666754c88899529540
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gutenprint-bin/package.nix | 87 ++++++++++++++++++++++
 pkgs/misc/drivers/gutenprint/bin.nix       | 87 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 -
 4 files changed, 88 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/gu/gutenprint-bin/package.nix
 delete mode 100644 pkgs/misc/drivers/gutenprint/bin.nix

diff --git a/pkgs/by-name/gu/gutenprint-bin/package.nix b/pkgs/by-name/gu/gutenprint-bin/package.nix
new file mode 100644
index 000000000000..bfd52df28b88
--- /dev/null
+++ b/pkgs/by-name/gu/gutenprint-bin/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rpm,
+  cpio,
+  zlib,
+}:
+
+/*
+  usage: (sorry, its still impure but works!)
+
+  impure directory:
+  mkdir /opt/gutenprint; sudo cp -r $(nix-build -A gutenprint-bin -f $NIXPGS_ALL) /opt/gutenprint
+
+  add the following lines to bindirCmds property of  printing/cupsd.nix:
+
+    ln -s ${pkgs.gutenprint-bin}/lib/cups/backend/* $out/lib/cups/backend/
+    ln -s ${pkgs.gutenprint-bin}/lib/cups/filter/* $out/lib/cups/filter/
+    mkdir -p $out/lib/cups/model
+    cat ${pkgs.gutenprint-bin}/ppds/Canon/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd.gz |gunzip > $out/lib/cups/model/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd
+    sed -i 's@/opt/gutenprint/cups@${pkgs.gutenprint-bin}/cups@' $out/lib/cups/model/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd
+
+  Then rebuild your system and add your printer using the the localhost:603 cups web interface
+  select the extracted .ppd file which can be found in the model directory of
+  sed -n 's/^ServerBin //p' $(sed -n 's/respawn.*-c \(.*''\) -F.*''/\1/p' /etc/event.d/cupsd)
+  (sorry, cups still doesn't see it. You could copy it into /nix/store/
+  *-cups/lib/cups/model/ and you would be able to select canon -> PIXMA 4000
+  then. I've tried that.
+
+  TODO tidy this all up. Find source instead of binary. Fix paths ... Find out how to check ink levels etc
+*/
+
+stdenv.mkDerivation {
+  pname = "cups-gutenprint-binary";
+  version = "5.0.1";
+
+  src =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      fetchurl {
+        url = "https://www.openprinting.org/download/printdriver/debian/dists/lsb3.1/main/binary-amd64/gutenprint_5.0.1-1lsb3.1_amd64.deb";
+        sha256 = "0an5gba6r6v54r53s2gj2fjk8fzpl4lrksjas2333528b0k8gbbc";
+      }
+    else
+      throw "TODO"; # get from openprint.com -> drivers -> gutenprint
+
+  buildInputs = [
+    rpm
+    cpio
+  ];
+
+  dontUnpack = true;
+  dontInstall = true;
+  dontFixup = true;
+
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    zlib
+  ];
+
+  buildPhase = ''
+    ar -x $src data.tar.gz
+    tar xfz data.tar.gz
+    cp -r opt/gutenprint $out
+
+    for p in \
+        $out/cups/lib/driver/gutenprint.5.0 \
+        $out/bin/{escputil,cups-calibrate} \
+        $out/cups/lib/driver/gutenprint.5.0 \
+        $out/cups/lib/filter/{rastertogutenprint.5.0,commandtocanon,commandtoepson} \
+        $out/cups/lib/backend/{canon,epson} \
+        $out/sbin/cups-genppd.5.0 \
+      ; do
+      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+          --set-rpath $libPath $p
+    done
+
+    mkdir $out/lib
+    ln -s $out/cups/lib $out/lib/cups
+  '';
+
+  meta = {
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    description = "Some additional CUPS drivers including Canon drivers";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/misc/drivers/gutenprint/bin.nix b/pkgs/misc/drivers/gutenprint/bin.nix
deleted file mode 100644
index 66cf34baa2aa..000000000000
--- a/pkgs/misc/drivers/gutenprint/bin.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  rpm,
-  cpio,
-  zlib,
-}:
-
-/*
-  usage: (sorry, its still impure but works!)
-
-  impure directory:
-  mkdir /opt/gutenprint; sudo cp -r $(nix-build -A gutenprintBin -f $NIXPGS_ALL) /opt/gutenprint
-
-  add the following lines to bindirCmds property of  printing/cupsd.nix:
-
-    ln -s ${pkgs.gutenprintBin}/lib/cups/backend/* $out/lib/cups/backend/
-    ln -s ${pkgs.gutenprintBin}/lib/cups/filter/* $out/lib/cups/filter/
-    mkdir -p $out/lib/cups/model
-    cat ${pkgs.gutenprintBin}/ppds/Canon/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd.gz |gunzip > $out/lib/cups/model/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd
-    sed -i 's@/opt/gutenprint/cups@${pkgs.gutenprintBin}/cups@' $out/lib/cups/model/Canon-PIXMA_iP4000-gutenprint.5.0.sim-en.ppd
-
-  Then rebuild your system and add your printer using the the localhost:603 cups web interface
-  select the extracted .ppd file which can be found in the model directory of
-  sed -n 's/^ServerBin //p' $(sed -n 's/respawn.*-c \(.*''\) -F.*''/\1/p' /etc/event.d/cupsd)
-  (sorry, cups still doesn't see it. You could copy it into /nix/store/
-  *-cups/lib/cups/model/ and you would be able to select canon -> PIXMA 4000
-  then. I've tried that.
-
-  TODO tidy this all up. Find source instead of binary. Fix paths ... Find out how to check ink levels etc
-*/
-
-stdenv.mkDerivation {
-  pname = "cups-gutenprint-binary";
-  version = "5.0.1";
-
-  src =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://www.openprinting.org/download/printdriver/debian/dists/lsb3.1/main/binary-amd64/gutenprint_5.0.1-1lsb3.1_amd64.deb";
-        sha256 = "0an5gba6r6v54r53s2gj2fjk8fzpl4lrksjas2333528b0k8gbbc";
-      }
-    else
-      throw "TODO"; # get from openprint.com -> drivers -> gutenprint
-
-  buildInputs = [
-    rpm
-    cpio
-  ];
-
-  dontUnpack = true;
-  dontInstall = true;
-  dontFixup = true;
-
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    zlib
-  ];
-
-  buildPhase = ''
-    ar -x $src data.tar.gz
-    tar xfz data.tar.gz
-    cp -r opt/gutenprint $out
-
-    for p in \
-        $out/cups/lib/driver/gutenprint.5.0 \
-        $out/bin/{escputil,cups-calibrate} \
-        $out/cups/lib/driver/gutenprint.5.0 \
-        $out/cups/lib/filter/{rastertogutenprint.5.0,commandtocanon,commandtoepson} \
-        $out/cups/lib/backend/{canon,epson} \
-        $out/sbin/cups-genppd.5.0 \
-      ; do
-      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          --set-rpath $libPath $p
-    done
-
-    mkdir $out/lib
-    ln -s $out/cups/lib $out/lib/cups
-  '';
-
-  meta = {
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    description = "Some additional CUPS drivers including Canon drivers";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 420b5c033719..97dcb738c696 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -918,6 +918,7 @@ mapAliases {
   gtkperf = throw "'gtkperf' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
   guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and accumulated many vulnerabilities"; # Added 2024-06-09
   guile-disarchive = disarchive; # Added 2023-10-27
+  gutenprintBin = gutenprint-bin; # Added 2025-08-21
 
   ### H ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae9960872814..4af2803115eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15322,8 +15322,6 @@ with pkgs;
 
   gutenprint = callPackage ../misc/drivers/gutenprint { };
 
-  gutenprintBin = callPackage ../misc/drivers/gutenprint/bin.nix { };
-
   dcp375cwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp375cw { }).driver;
 
   dcp375cw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp375cw { }).cupswrapper;
