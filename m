From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] gnuk: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:42 +0000
Message-ID: <482587.patch.62f38a80e02d@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/62f38a80e02dc7cf4a797785f8481b390863a944
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gn/gnuk/package.nix | 72 +++++++++++++++++++++++++++++++
 pkgs/misc/gnuk/default.nix       | 73 --------------------------------
 pkgs/top-level/all-packages.nix  |  5 ---
 3 files changed, 72 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnuk/package.nix
 delete mode 100644 pkgs/misc/gnuk/default.nix

diff --git a/pkgs/by-name/gn/gnuk/package.nix b/pkgs/by-name/gn/gnuk/package.nix
new file mode 100644
index 000000000000..a21d33925323
--- /dev/null
+++ b/pkgs/by-name/gn/gnuk/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkgsCross,
+  makeWrapper,
+  python3Packages,
+
+  # Default FSIJ IDs
+  vid ? "234b",
+  pid ? "0000",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnuk";
+  version = "2.2";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "gnuk-team";
+    repo = "gnuk/gnuk";
+    rev = "release/${finalAttrs.version}";
+    hash = "sha256-qY/dwkcPJiPx/+inSxH7w7a0v3cWUQDX+NYJwUjnkMY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkgsCross.arm-embedded.buildPackages.gcc
+    pkgsCross.arm-embedded.buildPackages.binutils
+    makeWrapper
+  ];
+
+  buildInputs = with python3Packages; [
+    python
+    pyusb
+    colorama
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  configureFlags = [ "--vidpid=${vid}:${pid}" ];
+
+  # TODO: Check how many of these patches are actually needed.
+  installPhase = ''
+    mkdir -p $out/bin
+
+    find . -name gnuk.bin -exec cp {} $out \;
+
+    #sed -i 's,Exception as e,IOError as e,' ../tool/stlinkv2.py
+    sed -i ../tool/stlinkv2.py \
+      -e "1a import array" \
+      -e "s,\(data_received =\) (),\1 array.array('B'),g" \
+      -e "s,\(data_received\) = data_received + \(.*\),\1.extend(\2),g"
+    cp ../tool/stlinkv2.py $out/bin/stlinkv2
+    wrapProgram $out/bin/stlinkv2 --prefix PYTHONPATH : "$PYTHONPATH"
+
+    # Some useful helpers
+    echo "#! ${stdenv.shell} -e" | tee $out/bin/{unlock,flash}
+    echo "$out/bin/stlinkv2 -u \$@" >> $out/bin/unlock
+    echo "$out/bin/stlinkv2 -b \$@ $out/gnuk.bin" >> $out/bin/flash
+    chmod +x $out/bin/{unlock,flash}
+  '';
+
+  meta = {
+    homepage = "https://www.fsij.org/category/gnuk.html";
+    description = "Implementation of USB cryptographic token for gpg";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+    broken = true; # Needs Picolib, which is not packaged in Nixpkgs.
+  };
+})
diff --git a/pkgs/misc/gnuk/default.nix b/pkgs/misc/gnuk/default.nix
deleted file mode 100644
index 98eb9c12aef0..000000000000
--- a/pkgs/misc/gnuk/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  gcc-arm-embedded,
-  binutils-arm-embedded,
-  makeWrapper,
-  python3Packages,
-
-  # Default FSIJ IDs
-  vid ? "234b",
-  pid ? "0000",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnuk";
-  version = "2.2";
-
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "gnuk-team";
-    repo = "gnuk/gnuk";
-    rev = "release/${finalAttrs.version}";
-    hash = "sha256-qY/dwkcPJiPx/+inSxH7w7a0v3cWUQDX+NYJwUjnkMY=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    gcc-arm-embedded
-    binutils-arm-embedded
-    makeWrapper
-  ];
-
-  buildInputs = with python3Packages; [
-    python
-    pyusb
-    colorama
-  ];
-
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  configureFlags = [ "--vidpid=${vid}:${pid}" ];
-
-  # TODO: Check how many of these patches are actually needed.
-  installPhase = ''
-    mkdir -p $out/bin
-
-    find . -name gnuk.bin -exec cp {} $out \;
-
-    #sed -i 's,Exception as e,IOError as e,' ../tool/stlinkv2.py
-    sed -i ../tool/stlinkv2.py \
-      -e "1a import array" \
-      -e "s,\(data_received =\) (),\1 array.array('B'),g" \
-      -e "s,\(data_received\) = data_received + \(.*\),\1.extend(\2),g"
-    cp ../tool/stlinkv2.py $out/bin/stlinkv2
-    wrapProgram $out/bin/stlinkv2 --prefix PYTHONPATH : "$PYTHONPATH"
-
-    # Some useful helpers
-    echo "#! ${stdenv.shell} -e" | tee $out/bin/{unlock,flash}
-    echo "$out/bin/stlinkv2 -u \$@" >> $out/bin/unlock
-    echo "$out/bin/stlinkv2 -b \$@ $out/gnuk.bin" >> $out/bin/flash
-    chmod +x $out/bin/{unlock,flash}
-  '';
-
-  meta = {
-    homepage = "https://www.fsij.org/category/gnuk.html";
-    description = "Implementation of USB cryptographic token for gpg";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    broken = true; # Needs Picolib, which is not packaged in Nixpkgs.
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a578061d6f..261898b19782 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13108,11 +13108,6 @@ with pkgs;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
   };
 
-  gnuk = callPackage ../misc/gnuk {
-    gcc-arm-embedded = pkgsCross.arm-embedded.buildPackages.gcc;
-    binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
-  };
-
   helmfile-wrapped = helmfile.override {
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
