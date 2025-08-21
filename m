From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] utsushi-networkscan: move to by-name
Date: Thu, 21 Aug 2025 08:34:25 +0000
Message-ID: <435514.patch.c48b39b1361a@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/c48b39b1361a02a9f4d49cb82dae696ab748f926
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ut/utsushi-networkscan/package.nix        | 40 +++++++++++++++++++
 pkgs/misc/drivers/utsushi/networkscan.nix     | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ut/utsushi-networkscan/package.nix
 delete mode 100644 pkgs/misc/drivers/utsushi/networkscan.nix

diff --git a/pkgs/by-name/ut/utsushi-networkscan/package.nix b/pkgs/by-name/ut/utsushi-networkscan/package.nix
new file mode 100644
index 000000000000..7f339c15e404
--- /dev/null
+++ b/pkgs/by-name/ut/utsushi-networkscan/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rpmextract,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "imagescan-plugin-networkscan";
+  imagescanVersion = "3.65.0";
+  version = "1.1.4";
+
+  src = fetchurl {
+    urls = [
+      "https://buzo.eu/mirror/epson/imagescan-bundle-fedora-32-${imagescanVersion}.x64.rpm.tar.gz"
+      "https://web.archive.org/web/20221027001620if_/https://download2.ebz.epson.net/imagescanv3/fedora/latest1/rpm/x64/imagescan-bundle-fedora-32-${imagescanVersion}.x64.rpm.tar.gz"
+    ];
+    sha256 = "sha256-fxi63sV+YJOlv1aVTfCPIXOPfNAo+R7zNPvA11sFmMk=";
+  };
+
+  nativeBuildInputs = [ rpmextract ];
+
+  installPhase = ''
+    rpmextract plugins/imagescan-plugin-networkscan-${version}-*.x86_64.rpm
+    install -Dm755 usr/libexec/utsushi/networkscan $out/libexec/utsushi/networkscan
+    patchelf \
+      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc ]} \
+      $out/libexec/utsushi/networkscan
+  '';
+
+  meta = with lib; {
+    homepage = "https://support.epson.net/linux/en/imagescanv3.php";
+    description = "Network scan plugin for ImageScan v3";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ abbradar ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/misc/drivers/utsushi/networkscan.nix b/pkgs/misc/drivers/utsushi/networkscan.nix
deleted file mode 100644
index 7f339c15e404..000000000000
--- a/pkgs/misc/drivers/utsushi/networkscan.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  rpmextract,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "imagescan-plugin-networkscan";
-  imagescanVersion = "3.65.0";
-  version = "1.1.4";
-
-  src = fetchurl {
-    urls = [
-      "https://buzo.eu/mirror/epson/imagescan-bundle-fedora-32-${imagescanVersion}.x64.rpm.tar.gz"
-      "https://web.archive.org/web/20221027001620if_/https://download2.ebz.epson.net/imagescanv3/fedora/latest1/rpm/x64/imagescan-bundle-fedora-32-${imagescanVersion}.x64.rpm.tar.gz"
-    ];
-    sha256 = "sha256-fxi63sV+YJOlv1aVTfCPIXOPfNAo+R7zNPvA11sFmMk=";
-  };
-
-  nativeBuildInputs = [ rpmextract ];
-
-  installPhase = ''
-    rpmextract plugins/imagescan-plugin-networkscan-${version}-*.x86_64.rpm
-    install -Dm755 usr/libexec/utsushi/networkscan $out/libexec/utsushi/networkscan
-    patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc ]} \
-      $out/libexec/utsushi/networkscan
-  '';
-
-  meta = with lib; {
-    homepage = "https://support.epson.net/linux/en/imagescanv3.php";
-    description = "Network scan plugin for ImageScan v3";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ abbradar ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c1cbccb0e1f..9826390c0387 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15387,8 +15387,6 @@ with pkgs;
 
   utsushi = callPackage ../misc/drivers/utsushi { };
 
-  utsushi-networkscan = callPackage ../misc/drivers/utsushi/networkscan.nix { };
-
   image_optim = callPackage ../applications/graphics/image_optim { inherit (nodePackages) svgo; };
 
   libjack2 = jack2.override { prefix = "lib"; };
