From: "Zain Kergaye" <zain4utah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartus-prime-lite-dark: init at 24.1std.0.1077
Date: Sat, 04 Oct 2025 22:49:37 +0000
Message-ID: <448668.patch.ee7049eb4544@nixpkgs.nixlore.dev>
In-Reply-To: <448668@nixpkgs.nixlore.dev>
References: <448668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448668/commits/ee7049eb4544ea9ae61283deafd77d381c00a536
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squash this

squash this pt2
---
 .../qu/quartus-prime-lite-dark/package.nix    | 238 ++++++++++++++++++
 .../qu/quartus-prime-lite-dark/quartus.nix    | 137 ++++++++++
 2 files changed, 375 insertions(+)
 create mode 100644 pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
 create mode 100644 pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix

diff --git a/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix b/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
new file mode 100644
index 000000000000..b712fc4f2de9
--- /dev/null
+++ b/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
@@ -0,0 +1,238 @@
+{
+  lib,
+  buildFHSEnv,
+  callPackage,
+  makeDesktopItem,
+  runtimeShell,
+  runCommand,
+  unstick,
+  quartus-prime-lite,
+  fetchFromGitHub,
+  libfaketime,
+  pkgsi686Linux,
+  withQuesta ? true,
+  supportedDevices ? [
+    "Arria II"
+    "Cyclone V"
+    "Cyclone IV"
+    "Cyclone 10 LP"
+    "MAX II/V"
+    "MAX 10 FPGA"
+  ],
+  unwrapped ? callPackage ./quartus.nix { inherit unstick supportedDevices withQuesta; },
+  extraProfile ? "",
+}:
+
+let
+  quartusDarkStylesheet = fetchFromGitHub {
+    owner = "sandervanthul";
+    repo = "quartus-stylesheet-dark";
+    rev = "87342034bb4ec1efedf6e2664ab98a4a396bda66";
+    hash = "sha256-XQguSj0NbT5p3yxRnB/XYptw143c3eaVXv2lZixKVq0=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "quartus-prime-lite-dark";
+    exec = "quartus -stylesheet=${quartusDarkStylesheet}/quartus_stylesheet_dark.qss";
+    icon = "quartus";
+    desktopName = "Quartus dark";
+    genericName = "Quartus Prime dark";
+    categories = [ "Development" ];
+  };
+in
+# I think questa_fse/linux/vlm checksums itself, so use FHSUserEnv instead of `patchelf`
+buildFHSEnv rec {
+  pname = "quartus-prime-lite-dark"; # wrapped
+  inherit (unwrapped) version;
+
+  targetPkgs =
+    pkgs: with pkgs; [
+      (runCommand "ld-lsb-compat" { } (
+        ''
+          mkdir -p "$out/lib"
+          ln -sr "${glibc}/lib/ld-linux-x86-64.so.2" "$out/lib/ld-lsb-x86-64.so.3"
+        ''
+        + lib.optionalString withQuesta ''
+          ln -sr "${pkgsi686Linux.glibc}/lib/ld-linux.so.2" "$out/lib/ld-lsb.so.3"
+        ''
+      ))
+      # quartus requirements
+      glib
+      xorg.libICE
+      xorg.libSM
+      xorg.libXau
+      xorg.libXdmcp
+      xorg.libXScrnSaver
+      libudev0-shim
+      bzip2
+      brotli
+      expat
+      dbus
+      # qsys requirements
+      xorg.libXtst
+      xorg.libXi
+      dejavu_fonts
+      gnumake
+    ];
+
+  # Also support 32-bit executables used by simulator.
+  multiArch = withQuesta;
+
+  # these libs are installed as 64 bit, plus as 32 bit when multiArch is true
+  multiPkgs =
+    pkgs:
+    with pkgs;
+    let
+      # This seems ugly - can we override `libpng = libpng12` for all `pkgs`?
+      freetype = pkgs.freetype.override { libpng = libpng12; };
+      fontconfig = pkgs.fontconfig.override { inherit freetype; };
+      libXft = pkgs.xorg.libXft.override { inherit freetype fontconfig; };
+    in
+    [
+      # questa requirements
+      libxml2
+      ncurses5
+      unixODBC
+      libXft
+      # common requirements
+      freetype
+      fontconfig
+      xorg.libX11
+      xorg.libXext
+      xorg.libXrender
+      libxcrypt-legacy
+    ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications $out/share/icons/hicolor/64x64/apps
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+    ln -s ${unwrapped}/quartus/adm/quartusii.png $out/share/icons/hicolor/64x64/apps/quartus.png
+
+    progs_to_wrap=(
+      "${unwrapped}"/quartus/bin/*
+      "${unwrapped}"/quartus/sopc_builder/bin/qsys-{generate,edit,script}
+      "${unwrapped}"/questa_fse/bin/*
+      "${unwrapped}"/questa_fse/linux_x86_64/lmutil
+    )
+
+    wrapper=$out/bin/${pname}
+    progs_wrapped=()
+    for prog in ''${progs_to_wrap[@]}; do
+        relname="''${prog#"${unwrapped}/"}"
+        bname="$(basename "$relname")"
+        wrapped="$out/$relname"
+        progs_wrapped+=("$wrapped")
+        mkdir -p "$(dirname "$wrapped")"
+        echo "#!${runtimeShell}" >> "$wrapped"
+        NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK=1
+        case "$relname" in
+            questa_fse/*)
+                echo "export NIXPKGS_IS_QUESTA_WRAPPER=1" >> "$wrapped"
+                # Any use of LD_PRELOAD breaks Questa, so disable the
+                # SOURCE_DATE_EPOCH code path.
+                NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK=0
+                ;;
+        esac
+        # SOURCE_DATE_EPOCH blocklist for programs that are known to hang/break
+        # with fixed/static clock.
+        case "$bname" in
+            jtagd|quartus_pgm|quartus)
+                NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK=0
+                ;;
+        esac
+        echo "export NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK=$NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK" >> "$wrapped"
+        echo "exec $wrapper $prog \"\$@\"" >> "$wrapped"
+    done
+
+    cd $out
+    chmod +x ''${progs_wrapped[@]}
+    # link into $out/bin so executables become available on $PATH
+    ln --symbolic --relative --target-directory ./bin ''${progs_wrapped[@]}
+  '';
+
+  profile = ''
+    # LD_PRELOAD fixes issues in the licensing system that cause memory corruption and crashes when
+    # starting most operations in many containerized environments, including WSL2, Docker, and LXC
+    # (a similiar fix involving LD_PRELOADing tcmalloc did not solve the issue in my situation)
+    # https://community.intel.com/t5/Intel-FPGA-Software-Installation/Running-Quartus-Prime-Standard-on-WSL-crashes-in-libudev-so/m-p/1189032
+    #
+    # But, as can be seen in the above resource, LD_PRELOADing libudev breaks
+    # compiling encrypted device libraries in Questa (with error
+    # `(vlog-2163) Macro `<protected> is undefined.`), so only use LD_PRELOAD
+    # for non-Questa wrappers.
+    if [ "$NIXPKGS_IS_QUESTA_WRAPPER" != 1 ]; then
+        export LD_PRELOAD=''${LD_PRELOAD:+$LD_PRELOAD:}/usr/lib/libudev.so.0
+    fi
+
+    # Implement the SOURCE_DATE_EPOCH specification for reproducible builds
+    # (https://reproducible-builds.org/specs/source-date-epoch).
+    # Require opt-in with NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD=1 for now, in case
+    # the blocklist is incomplete.
+    if [ -n "$SOURCE_DATE_EPOCH" ] && [ "$NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD" = 1 ] && [ "$NIXPKGS_QUARTUS_THIS_PROG_SUPPORTS_FIXED_CLOCK" = 1 ]; then
+        export LD_LIBRARY_PATH="${
+          lib.makeLibraryPath [
+            libfaketime
+            pkgsi686Linux.libfaketime
+          ]
+        }''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+        export LD_PRELOAD=libfaketime.so.1''${LD_PRELOAD:+:$LD_PRELOAD}
+        export FAKETIME_FMT="%s"
+        export FAKETIME="$SOURCE_DATE_EPOCH"
+    fi
+  ''
+  + extraProfile;
+
+  # Run the wrappers directly, instead of going via bash.
+  runScript = "";
+
+  passthru = {
+    inherit unwrapped;
+    tests = {
+      buildSof =
+        runCommand "quartus-prime-lite-test-build-sof"
+          {
+            nativeBuildInputs = [ quartus-prime-lite ];
+            env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
+          }
+          ''
+            cat >mydesign.vhd <<EOF
+            library ieee;
+            use ieee.std_logic_1164.all;
+
+            entity mydesign is
+            port (
+                in_0: in std_logic;
+                in_1: in std_logic;
+                out_1: out std_logic
+            );
+            end mydesign;
+
+            architecture dataflow of mydesign is
+            begin
+                out_1 <= in_0 and in_1;
+            end dataflow;
+            EOF
+
+            quartus_sh --flow compile mydesign
+
+            if ! [ -f mydesign.sof ]; then
+                echo "error: failed to produce mydesign.sof" >&2
+                exit 1
+            fi
+
+            sha1sum mydesign.sof > "$out"
+          '';
+      questaEncryptedModel =
+        runCommand "quartus-prime-lite-test-questa-encrypted-model"
+          {
+            env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
+          }
+          ''
+            "${quartus-prime-lite}/bin/vlog" "${quartus-prime-lite.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
+            touch "$out"
+          '';
+    };
+  };
+
+  inherit (unwrapped) meta;
+}
diff --git a/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix
new file mode 100644
index 000000000000..c6d750ea8d2e
--- /dev/null
+++ b/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix
@@ -0,0 +1,137 @@
+{
+  stdenv,
+  lib,
+  unstick,
+  fetchurl,
+  withQuesta ? true,
+  supportedDevices ? [
+    "Arria II"
+    "Cyclone V"
+    "Cyclone IV"
+    "Cyclone 10 LP"
+    "MAX II/V"
+    "MAX 10 FPGA"
+  ],
+}:
+
+let
+  deviceIds = {
+    "Arria II" = "arria_lite";
+    "Cyclone V" = "cyclonev";
+    "Cyclone IV" = "cyclone";
+    "Cyclone 10 LP" = "cyclone10lp";
+    "MAX II/V" = "max";
+    "MAX 10 FPGA" = "max10";
+  };
+
+  supportedDeviceIds =
+    assert lib.assertMsg (lib.all (
+      name: lib.hasAttr name deviceIds
+    ) supportedDevices) "Supported devices are: ${lib.concatStringsSep ", " (lib.attrNames deviceIds)}";
+    lib.listToAttrs (
+      map (name: {
+        inherit name;
+        value = deviceIds.${name};
+      }) supportedDevices
+    );
+
+  unsupportedDeviceIds = lib.filterAttrs (
+    name: value: !(lib.hasAttr name supportedDeviceIds)
+  ) deviceIds;
+
+  componentHashes = {
+    "arria_lite" = "sha256-ASvi9YX15b4XXabGjkuR5wl9wDwCijl8s750XTR/4XU=";
+    "cyclone" = "sha256-iNA4S5mssffgn29NUhibJk6iKnmJ+vG9LYY3W+nnqcI=";
+    "cyclone10lp" = "sha256-247yR2fm5A3LWRjePJU99z1NBYziV8WkPL05wHJ4Z1Q=";
+    "cyclonev" = "sha256-Fa1PQ3pp9iTPYQljeKGyxHIXHaSolJZR8vXVb3gEN7g=";
+    "max" = "sha256-lAA1CgSfAjfilLDhRzfU2OkzGAChk7TMFckeboMB4mI=";
+    "max10" = "sha256-edycBj0P3qwLN2YS//QpCHQeGOW8WM0RqTIWdGAkEv8=";
+  };
+
+  version = "24.1std.0.1077";
+
+  download =
+    { name, sha256 }:
+    fetchurl {
+      inherit name sha256;
+      # e.g. "23.1std.1.993" -> "23.1std/993"
+      url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor version}std/${lib.elemAt (lib.splitVersion version) 4}/ib_installers/${name}";
+    };
+
+  installers = map download (
+    [
+      {
+        name = "QuartusLiteSetup-${version}-linux.run";
+        sha256 = "sha256-NFWT1VWcb3gun7GhpPbHzR3SIYBMpK40jESXS/vC5II=";
+      }
+    ]
+    ++ lib.optional withQuesta {
+      name = "QuestaSetup-${version}-linux.run";
+      sha256 = "sha256-4+Y34UiJwenlIp/XKzMs+2aYZt/Y6XmNmiYyXVmOQkc=";
+    }
+  );
+  components = map (
+    id:
+    download {
+      name = "${id}-${version}.qdz";
+      sha256 = lib.getAttr id componentHashes;
+    }
+  ) (lib.attrValues supportedDeviceIds);
+
+in
+stdenv.mkDerivation {
+  inherit version;
+  pname = "quartus-prime-lite-unwrapped";
+
+  nativeBuildInputs = [ unstick ];
+
+  buildCommand =
+    let
+      copyInstaller = installer: ''
+        # `$(cat $NIX_CC/nix-support/dynamic-linker) $src[0]` often segfaults, so cp + patchelf
+        cp ${installer} $TEMP/${installer.name}
+        chmod u+w,+x $TEMP/${installer.name}
+        patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
+      '';
+      copyComponent = component: "cp ${component} $TEMP/${component.name}";
+      # leaves enabled: quartus, devinfo
+      disabledComponents = [
+        "quartus_help"
+        "quartus_update"
+        "questa_fe"
+      ]
+      ++ (lib.optional (!withQuesta) "questa_fse")
+      ++ (lib.attrValues unsupportedDeviceIds);
+    in
+    ''
+      echo "setting up installer..."
+      ${lib.concatMapStringsSep "\n" copyInstaller installers}
+      ${lib.concatMapStringsSep "\n" copyComponent components}
+
+      echo "executing installer..."
+      # "Could not load seccomp program: Invalid argument" might occur if unstick
+      # itself is compiled for x86_64 instead of the non-x86 host. In that case,
+      # override the input.
+      unstick $TEMP/${(builtins.head installers).name} \
+        --disable-components ${lib.concatStringsSep "," disabledComponents} \
+        --mode unattended --installdir $out --accept_eula 1
+
+      echo "cleaning up..."
+      rm -r $out/uninstall $out/logs
+
+      # replace /proc pentium check with a true statement. this allows usage under emulation.
+      substituteInPlace $out/quartus/adm/qenv.sh \
+        --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
+    '';
+
+  meta = with lib; {
+    homepage = "https://fpgasoftware.intel.com";
+    description = "FPGA design and simulation software";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [
+      zainkergaye
+    ];
+  };
+}
