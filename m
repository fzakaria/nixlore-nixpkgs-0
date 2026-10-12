From: =?utf-8?q?Aria_W=C4=99grzyn?= <git@ariac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivado: add vivado 2025.2
Date: Mon, 12 Oct 2026 18:40:33 +0000
Message-ID: <573308.patch.487465b77d78@nixpkgs.nixlore.dev>
In-Reply-To: <573308@nixpkgs.nixlore.dev>
References: <573308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573308/commits/487465b77d786aec8b18c7533c49e301ad589368
X-GitHub-Login: awariac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: femsci <nya@femsci.net>
---
 pkgs/by-name/vi/vivado/builder.sh  |  84 +++++++++++++++++
 pkgs/by-name/vi/vivado/package.nix | 139 +++++++++++++++++++++++++++++
 2 files changed, 223 insertions(+)
 create mode 100644 pkgs/by-name/vi/vivado/builder.sh
 create mode 100644 pkgs/by-name/vi/vivado/package.nix

diff --git a/pkgs/by-name/vi/vivado/builder.sh b/pkgs/by-name/vi/vivado/builder.sh
new file mode 100644
index 000000000000..a6c437c7a6b1
--- /dev/null
+++ b/pkgs/by-name/vi/vivado/builder.sh
@@ -0,0 +1,84 @@
+# This build script is largely based on the following MIT-licensed works:
+# https://github.com/lukaslaobeyer/nix-fpgapkgs
+# Copyright (c) 2020 Lukas Lao Beyer
+# https://github.com/lschuermann/nur-packages
+# Copyright (c) 2021-2025 Leon Schuermann <leon@is.currently.online>
+
+source $stdenv/setup
+
+echo "Running Xilinx Vivado installer..."
+
+mkdir -p $out/opt
+
+export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${libPath}"
+
+cat > install_config.txt <<EOF
+#### Vivado ML Standard Install Configuration ####
+Edition=Vivado ML Standard
+
+Product=Vivado
+
+# Path where Xilinx software will be installed.
+Destination=$out/opt
+
+# Choose the Products/Devices the you would like to install.
+Modules=$devices
+
+# Choose the post install scripts you'd like to run as part of the finalization step. Please note that some of these scripts may require user interaction during runtime.
+InstallOptions=
+
+## Shortcuts and File associations ##
+# Choose whether Start menu/Application menu shortcuts will be created or not.
+CreateProgramGroupShortcuts=0
+
+# Choose the name of the Start menu/Application menu shortcut. This setting will be ignored if you choose NOT to create shortcuts.
+ProgramGroupFolder=Xilinx Design Tools
+
+# Choose whether shortcuts will be created for All users or just the Current user. Shortcuts can be created for all users only if you run the installer as administrator.
+CreateShortcutsForAllUsers=0
+
+# Choose whether shortcuts will be created on the desktop or not.
+CreateDesktopShortcuts=0
+
+# Choose whether file associations will be created or not.
+CreateFileAssociation=0
+
+# Choose whether disk usage will be optimized (reduced) after installation
+EnableDiskUsageOptimization=1
+EOF
+
+# The installer will be killed as soon as it says that post install
+# tasks have failed.  This is required because it tries to run the
+# unpatched scripts to check if the installation has
+# succeeded. However, these scripts will fail because they have not
+# been patched yet, and the installer will proceed to delete the
+# installation if not killed.
+($extracted/xsetup --agree XilinxEULA,3rdPartyEULA --batch Install --config install_config.txt || true) | while read line
+do
+    [[ "${line}" == *"Execution of Pre/Post Installation Tasks Failed"* ]] && echo "killing installer!" && ((pkill -9 -f "$extracted/$builtinJavaBin") || true)
+    echo ${line}
+done
+
+
+# Patch installed files
+patchShebangs $out/opt/$version/Vivado/bin
+echo "Shebangs patched"
+
+autoPatchelf "$out/opt/$version/Vivado/bin/unwrapped/lnx64.o"
+
+patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/$version/Vivado/tps/lnx64/jre21.0.5_11/bin/java
+
+echo "ELFs patched"
+
+wrapProgram $out/opt/$version/Vivado/bin/vivado --prefix LD_LIBRARY_PATH : "$libPath"
+wrapProgram $out/opt/$version/Vivado/$builtinJavaBin --prefix LD_LIBRARY_PATH : "$libPath"
+
+# wrapProgram on its own will not work because of the way the Vivado
+# script runs ./launch. Therefore, we need even more patches...
+sed -i -- 's|`basename "\$0"`|vivado|g' $out/opt/$version/Vivado/bin/.vivado-wrapped
+sed -i -- 's|/bin/touch|/usr/bin/env touch|g' $out/opt/$version/Vivado/scripts/ISEWrap.sh
+
+# Add Vivado to bin folder
+mkdir $out/bin
+ln -s $out/opt/$version/Vivado/bin/vivado $out/bin/vivado
+
diff --git a/pkgs/by-name/vi/vivado/package.nix b/pkgs/by-name/vi/vivado/package.nix
new file mode 100644
index 000000000000..9338187affae
--- /dev/null
+++ b/pkgs/by-name/vi/vivado/package.nix
@@ -0,0 +1,139 @@
+{
+  autoPatchelfHook,
+  buildFHSEnv,
+  lib,
+  makeWrapper,
+  requireFile,
+  stdenv,
+  writeScript,
+
+  bash,
+  coreutils,
+  fontconfig,
+  freetype,
+  glib,
+  glibc,
+  gperftools,
+  gtk2,
+  hostname-debian,
+  liberation_ttf,
+  libpng,
+  libx11,
+  libxcb,
+  libxcrypt,
+  libxext,
+  libxi,
+  libxrender,
+  libxtst,
+  ncurses,
+  ncurses5,
+  patchelf,
+  pixman,
+  procps,
+  util-linuxMinimal,
+  zlib,
+
+  # Select which devices support do you want to install. This string follows install_config.txt format.
+  devices ? "Virtex UltraScale+ HBM:1,DocNav:1,Kintex UltraScale:1,Artix UltraScale+:1,Spartan-7:1,Artix-7:1,Virtex UltraScale+:1,Zynq UltraScale+ MPSoC:1,Zynq-7000:1,Virtex UltraScale+ 58G:1,Kintex-7:1,Install Devices for Kria SOMs and Starter Kits:1,Kintex UltraScale+:1",
+}:
+let
+  pname = "vivado";
+  version = "2025.2";
+  meta = {
+    description = "Suite for synthesis and analysis of hardware description language (HDL) designs";
+    homepage = "https://www.amd.com/en/products/software/adaptive-socs-and-fpgas/vivado.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ awariac ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  archiveName = "FPGAs_AdaptiveSoCs_Unified_SDI_2025.2_1114_2157_1.tar";
+  builtinJavaBin = "tps/lnx64/jre21.0.5_11/bin/java";
+
+  extractedSource = stdenv.mkDerivation rec {
+    pname = "vivado-installer-extracted";
+    inherit version;
+
+    src = requireFile rec {
+      name = archiveName;
+      url = "https://account.amd.com/en/forms/downloads/xef.html?filename=${archiveName}";
+      sha256 = "sha256-zRAhsEFm5DwNWcu97XsWh92l6drYkLgkkvhysv4ypyU=";
+      message = ''
+        Unfortunately, we cannot download file ${name} automatically.
+        Please go to ${url} to download it yourself, and add it to the Nix store with "nix-store --add-fixed"
+      '';
+    };
+
+    buildInputs = [ patchelf ];
+
+    inherit builtinJavaBin;
+    builder = writeScript "builder" ''
+      #! ${bash}/bin/bash
+      source $stdenv/setup
+
+      mkdir -p $out/
+      tar -xvf $src --strip-components=1 -C $out/ --wildcards "FPGAs_AdaptiveSoCs_Unified*"
+
+      patchShebangs $out/
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $out/${builtinJavaBin}
+      sed -i -- 's|/bin/rm|rm|g' $out/xsetup
+    '';
+  };
+
+  vivadoPackage = stdenv.mkDerivation {
+    inherit meta pname version;
+
+    nativeBuildInputs = [
+      zlib
+      autoPatchelfHook
+    ];
+    buildInputs = [
+      coreutils
+      hostname-debian
+      makeWrapper
+      patchelf
+      procps
+    ];
+
+    dontAutoPatchelf = true;
+    autoPatchelfIgnoreMissingDeps = [ "*" ];
+
+    extracted = "${extractedSource}";
+
+    inherit devices;
+    inherit builtinJavaBin;
+    builder = ./builder.sh;
+
+    libPath = lib.makeLibraryPath [
+      fontconfig
+      freetype
+      glib
+      glibc.dev
+      gperftools
+      gtk2
+      liberation_ttf
+      libpng
+      libx11
+      libxcb
+      libxcrypt
+      libxext
+      libxi
+      libxrender
+      libxtst
+      ncurses
+      ncurses5
+      pixman
+      stdenv.cc.cc
+      util-linuxMinimal
+      zlib
+    ];
+  };
+in
+buildFHSEnv {
+  inherit meta pname version;
+
+  targetPkgs = _pkgs: [ vivadoPackage ];
+
+  runScript = "vivado";
+}
