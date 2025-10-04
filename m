From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sat, 04 Oct 2025 15:23:02 +0000
Message-ID: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
In-Reply-To: <448561@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561/commits/6f80e9070507dc3c9451d108d6d4df844fea0a20
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi/base.nix         | 254 ------------------
 pkgs/by-name/in/intel-oneapi/hpc.nix          |  83 ------
 pkgs/by-name/in/intel-oneapi/package.nix      | 188 -------------
 pkgs/by-name/in/intel-oneapi/test.c           |  12 -
 .../libraries/intel-oneapi/base.nix           | 254 ++++++++++++++++++
 .../libraries/intel-oneapi/default.nix        | 188 +++++++++++++
 .../libraries/intel-oneapi/hpc.nix            |  83 ++++++
 .../development/libraries/intel-oneapi/test.c |  12 +
 pkgs/top-level/all-packages.nix               |   2 +
 9 files changed, 539 insertions(+), 537 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel-oneapi/base.nix
 delete mode 100644 pkgs/by-name/in/intel-oneapi/hpc.nix
 delete mode 100644 pkgs/by-name/in/intel-oneapi/package.nix
 delete mode 100644 pkgs/by-name/in/intel-oneapi/test.c
 create mode 100644 pkgs/development/libraries/intel-oneapi/base.nix
 create mode 100644 pkgs/development/libraries/intel-oneapi/default.nix
 create mode 100644 pkgs/development/libraries/intel-oneapi/hpc.nix
 create mode 100644 pkgs/development/libraries/intel-oneapi/test.c

diff --git a/pkgs/by-name/in/intel-oneapi/base.nix b/pkgs/by-name/in/intel-oneapi/base.nix
deleted file mode 100644
index 749009ad48b7..000000000000
--- a/pkgs/by-name/in/intel-oneapi/base.nix
+++ /dev/null
@@ -1,254 +0,0 @@
-{
-  lib,
-  fetchurl,
-  zlib,
-  rdma-core,
-  libpsm2,
-  ucx,
-  numactl,
-  level-zero,
-  pkg-config,
-  libdrm,
-  elfutils,
-  xorg,
-  glib,
-  nss,
-  nspr,
-  dbus,
-  at-spi2-atk,
-  cups,
-  gtk3,
-  pango,
-  cairo,
-  mesa,
-  expat,
-  libxkbcommon,
-  eudev,
-  alsa-lib,
-  ncurses5,
-  bzip2,
-  gdbm,
-  libxcrypt-legacy,
-  freetype,
-  gtk2,
-  gdk-pixbuf,
-  fontconfig,
-  libuuid,
-  sqlite,
-
-  # The list of components to install;
-  # Either [ "all" ], [ "default" ], or a custom list of components.
-  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
-  # Note that changing this will also change the `buildInputs` of the derivation.
-  # The default value is not "default" because some of the components in the defualt set are currently broken.
-  components ? [
-    "intel.oneapi.lin.advisor"
-    "intel.oneapi.lin.dpcpp-cpp-compiler"
-    "intel.oneapi.lin.dpcpp_dbg"
-    "intel.oneapi.lin.vtune"
-    "intel.oneapi.lin.mkl.devel"
-  ],
-
-  intel-oneapi,
-
-  # For tests
-  runCommand,
-  libffi,
-  stdenv,
-}:
-intel-oneapi.mkIntelOneApi (fa: {
-  pname = "intel-oneapi-base-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/3b7a16b3-a7b0-460f-be16-de0d64fa6b1e/intel-oneapi-base-toolkit-2025.2.1.44_offline.sh";
-    hash = "sha256-oVURJZG6uZ3YvYefUuqeakbaVR47ZgWduBV6bS6r5Dk=";
-  };
-
-  versionYear = "2025";
-  versionMajor = "2";
-  versionMinor = "1";
-  versionRel = "44";
-
-  inherit components;
-
-  # Figured out by looking at autoPatchelfHook failure output
-  depsByComponent = rec {
-    advisor = [
-      libdrm
-      zlib
-      gtk2
-      gdk-pixbuf
-      at-spi2-atk
-      glib
-      pango
-      gdk-pixbuf
-      cairo
-      fontconfig
-      glib
-      freetype
-      xorg.libX11
-      xorg.libXxf86vm
-      xorg.libXext
-      xorg.libxcb
-      xorg.libXcomposite
-      xorg.libXdamage
-      xorg.libXfixes
-      xorg.libXrandr
-      nss
-      dbus
-      cups
-      mesa
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    dpcpp-cpp-compiler = [
-      zlib
-      level-zero
-    ];
-    dpcpp_dbg = [
-      level-zero
-      zlib
-    ];
-    dpcpp-ct = [ zlib ];
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    vtune = [
-      libdrm
-      elfutils
-      zlib
-      xorg.libX11
-      xorg.libXext
-      xorg.libxcb
-      xorg.libXcomposite
-      xorg.libXdamage
-      xorg.libXfixes
-      xorg.libXrandr
-      glib
-      nss
-      dbus
-      at-spi2-atk
-      cups
-      gtk3
-      pango
-      cairo
-      mesa
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      at-spi2-atk
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
-    mkl = mpi ++ pti;
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-    # All too old, not in nixpkgs anymore
-    "libffi.so.6"
-    "libgdbm.so.4"
-    "libopencl-clang.so.14"
-  ];
-
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (fa) pname;
-    file = "base.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline";
-  };
-
-  passthru.tests = {
-    mkl-libs = stdenv.mkDerivation {
-      name = "intel-oneapi-test-mkl-libs";
-      unpackPhase = ''
-        cp ${./test.c} test.c
-      '';
-
-      nativeBuildInputs = [
-        pkg-config
-      ];
-      buildInputs = [ intel-oneapi.base ];
-
-      buildPhase = ''
-        # This will fail if no libs with mkl- in their name are found
-        libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
-        for lib in $libs; do
-          echo "Testing that the build succeeds with $lib" >&2
-          gcc test.c -o test-with-$lib $(pkg-config --cflags --libs $lib)
-        done
-      '';
-
-      doCheck = true;
-
-      checkPhase = ''
-        for lib in $libs; do
-          echo "Testing that the executable built with $lib runs" >&2
-          ./test-with-$lib
-        done
-      '';
-
-      installPhase = ''
-        touch "$out"
-      '';
-    };
-
-    all-binaries-run = runCommand "intel-oneapi-test-all-binaries-run" { } ''
-      # .*-32: 32-bit executables can't be properly patched by patchelf
-      # IMB-.*: all fail with a weird "bad file descriptor" error
-      # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
-      # gdb-openapi: Python not initialized
-      # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
-      # mpirun: can't find mpiexec.hydra for some reason
-      # sycl-ls, sycl-trace: doesn't respect --help
-      regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
-      export I_MPI_ROOT="${intel-oneapi.base}/mpi/latest"
-      for bin in "${intel-oneapi}"/bin/*; do
-        if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
-          echo "skipping $bin"
-          continue
-        fi
-        echo "trying to run $bin --help or -help"
-        "$bin" --help || "$bin" -help
-      done
-      touch "$out"
-    '';
-  };
-
-  meta = {
-    description = "Intel oneAPI Base Toolkit";
-    homepage = "https://software.intel.com/content/www/us/en/develop/tools/oneapi/base-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/in/intel-oneapi/hpc.nix b/pkgs/by-name/in/intel-oneapi/hpc.nix
deleted file mode 100644
index 181205a0ef76..000000000000
--- a/pkgs/by-name/in/intel-oneapi/hpc.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  fetchurl,
-
-  # The list of components to install;
-  # Either [ "all" ], [ "default" ], or a custom list of components.
-  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
-  # Note that changing this will also change the `buildInputs` of the derivation.
-  #
-  # If you want other components listed of the toolkit, consider using intel-oneapi.base instead;
-  # This are specifically the components that are not present there.
-  components ? [
-    "intel.oneapi.lin.dpcpp-cpp-compiler"
-    "intel.oneapi.lin.ifort-compiler"
-    "intel.oneapi.lin.mpi.devel"
-    "intel.oneapi.lin.tbb.devel"
-  ],
-
-  intel-oneapi,
-  zlib,
-  rdma-core,
-  libpsm2,
-  ucx,
-  libuuid,
-  numactl,
-  level-zero,
-  libffi,
-}:
-intel-oneapi.mkIntelOneApi (fa: {
-  pname = "intel-oneapi-hpc-toolkit";
-
-  src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/2d2a6686-ff06-44ce-baf0-ab84f8dafa89/intel-oneapi-hpc-toolkit-2025.2.1.44_offline.sh";
-    hash = "sha256-SC0eDu4TGf9bZB8aAX4AnIvguTpP0afOj9JqA63QSPs=";
-  };
-
-  versionYear = "2025";
-  versionMajor = "2";
-  versionMinor = "1";
-  versionRel = "44";
-
-  inherit components;
-
-  depsByComponent = {
-    mpi = [
-      zlib
-      rdma-core
-      libpsm2
-      ucx
-      libuuid
-      numactl
-      level-zero
-      libffi
-    ];
-    pti = [ level-zero ];
-    ifort-compiler = [ ];
-  };
-
-  autoPatchelfIgnoreMissingDeps = [
-    # Needs to be dynamically loaded as it depends on the hardware
-    "libcuda.so.1"
-  ];
-
-  passthru.updateScript = intel-oneapi.mkUpdateScript {
-    inherit (fa) pname;
-    file = "hpc.nix";
-    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit-download.html?packages=hpc-toolkit&hpc-toolkit-os=linux&hpc-toolkit-lin=offline";
-  };
-
-  meta = {
-    description = "Intel oneAPI HPC Toolkit";
-    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit.html";
-    license = with lib.licenses; [
-      intel-eula
-      issl
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      balsoft
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/by-name/in/intel-oneapi/package.nix b/pkgs/by-name/in/intel-oneapi/package.nix
deleted file mode 100644
index 217756b9a9c1..000000000000
--- a/pkgs/by-name/in/intel-oneapi/package.nix
+++ /dev/null
@@ -1,188 +0,0 @@
-{
-  lib,
-  callPackage,
-  stdenv,
-  ncurses5,
-  bc,
-  bubblewrap,
-  autoPatchelfHook,
-  python3,
-  libgcc,
-  glibc,
-  writeShellScript,
-  writeText,
-  writeTextFile,
-
-  # For the updater script
-  writeShellApplication,
-  curl,
-  jq,
-  htmlq,
-  common-updater-scripts,
-  writableTmpDirAsHomeHook,
-}:
-
-{
-  mkIntelOneApi = lib.extendMkDerivation {
-    constructDrv = stdenv.mkDerivation;
-
-    excludeDrvArgNames = [
-      "depsByComponent"
-      "components"
-    ];
-
-    extendDrvArgs =
-      fa:
-      {
-        pname,
-        versionYear,
-        versionMajor,
-        versionMinor,
-        versionRel,
-        src,
-        meta,
-        depsByComponent ? { },
-        postInstall ? "",
-        components ? [ "default" ],
-        ...
-      }@args:
-      let
-        shortName = name: builtins.elemAt (lib.splitString "." name) 3;
-      in
-      {
-        version = "${fa.versionYear}.${fa.versionMajor}.${fa.versionMinor}.${fa.versionRel}";
-
-        nativeBuildInputs = [
-          # Installer wants tput
-          ncurses5
-          # Used to check if there's enough disk space
-          bc
-          bubblewrap
-
-          autoPatchelfHook
-          writableTmpDirAsHomeHook
-        ];
-
-        buildInputs = [
-          # For patchShebangs
-          python3
-        ]
-        # autoPatchelfHook will add these libraries to RPATH as required
-        ++ lib.concatMap (
-          comp:
-          if comp == "all" || comp == "default" then
-            lib.concatLists (builtins.attrValues depsByComponent)
-          else
-            depsByComponent.${shortName comp} or [ ]
-        ) components;
-
-        phases = [
-          "installPhase"
-          "fixupPhase"
-        ];
-
-        # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
-        installPhase = ''
-          runHook preInstall
-          # The installer expects that the installation directory is already present
-          mkdir -p "$out"
-
-          # Required for the installer to find libstdc++
-          export LD_LIBRARY_PATH="${lib.makeLibraryPath [ libgcc.lib ]}"
-
-          # The installer is an insane four-stage rube goldberg machine:
-          # 1. Our $src (bash script) unpacks install.sh (bash script)
-          # 2. install.sh unpacks bootstrapper (dylinked binary with hardcoded interpreter in /lib)
-          # 3. bootstrapper unpacks installer (dylinked binary with hardcoded interpreter and libraries in /lib)
-          # 4. installer installs the actual components we need
-          #
-          # While stage 1 allows to "only extract", other stages always try running the next executable down, and remove stuff if they fail.
-          # I'm afraid this is the cleanest solution for now.
-          mkdir -p fhs-root/{lib,lib64}
-          ln -s "${glibc}/lib/"* fhs-root/lib/
-          ln -s "${glibc}/lib/"* fhs-root/lib64/
-          bwrap \
-            --bind fhs-root / \
-            --bind /nix /nix \
-            --ro-bind /bin /bin \
-            --dev /dev \
-            --proc /proc \
-            bash "$src" \
-              -a \
-              --silent \
-              --eula accept \
-              --install-dir "$out" \
-              --components ${lib.concatStringsSep ":" components}
-
-          # Non-reproducible
-          rm -rf "$out"/logs
-          # This contains broken symlinks and doesn't seem to be useful
-          rm -rf "$out"/.toolkit_linking_tool
-
-          ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt} "$out"
-
-          runHook postInstall
-        '';
-      };
-  };
-
-  mkUpdateScript =
-    {
-      pname,
-      downloadPage,
-      file,
-    }:
-    writeShellApplication {
-      name = "update-intel-oneapi";
-      runtimeInputs = [
-        curl
-        jq
-        htmlq
-        common-updater-scripts
-      ];
-      text = ''
-        download_page=${lib.escapeShellArg downloadPage}
-        pname=${lib.escapeShellArg pname}
-        nixpkgs="$(git rev-parse --show-toplevel)"
-        packageDir="$nixpkgs/pkgs/by-name/in/intel-oneapi"
-        file="$packageDir"/${lib.escapeShellArg file}
-
-        echo 'Figuring out the download URL' >&2
-
-        # Intel helpfully gives us a wget command to run so that we can download the toolkit installer, as part of their product page.
-        # This variable will contain that command (wget https://...), we will extract the URL from it.
-        wget_command="$(curl "$download_page" \
-          | htmlq 'code' --text \
-          | grep "wget.*$pname.*sh")"
-
-        regex="wget (.*$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)_offline[.]sh)"
-        if [[ "$wget_command" =~ $regex ]]; then
-            url="''${BASH_REMATCH[1]}"
-            versionYear="''${BASH_REMATCH[2]}"
-            versionMajor="''${BASH_REMATCH[3]}"
-            versionMinor="''${BASH_REMATCH[4]}"
-            versionRel="''${BASH_REMATCH[5]}"
-        else
-            echo "'$wget_command' does not match the expected format $regex" >&2
-            exit 1
-        fi
-
-        if [[ "$(grep 'url =' "$file")" =~ "$url" ]] && [[ "''${BASH_REMATCH[0]}" == "$url" ]]; then
-            echo "The URL is the same ($url), skipping update" >&2
-        else
-            echo "The new download URL is $url, prefetching it to store" >&2
-            hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")"
-        fi
-
-        sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
-        sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
-        sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
-        sed -i "s|versionRel = \".*\";|versionRel = \"$versionRel\";|" "$file"
-        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
-        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
-      '';
-    };
-
-  base = callPackage ./base.nix { };
-  hpc = callPackage ./hpc.nix { };
-}
diff --git a/pkgs/by-name/in/intel-oneapi/test.c b/pkgs/by-name/in/intel-oneapi/test.c
deleted file mode 100644
index 9413ac0c68e9..000000000000
--- a/pkgs/by-name/in/intel-oneapi/test.c
+++ /dev/null
@@ -1,12 +0,0 @@
-#include <assert.h>
-
-#include <mkl_cblas.h>
-
-int main() {
-  float u[] = {1., 2., 3.};
-  float v[] = {4., 5., 6.};
-
-  float dp = cblas_sdot(3, u, 1, v, 1);
-
-  assert(dp == 32.);
-}
diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
new file mode 100644
index 000000000000..749009ad48b7
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -0,0 +1,254 @@
+{
+  lib,
+  fetchurl,
+  zlib,
+  rdma-core,
+  libpsm2,
+  ucx,
+  numactl,
+  level-zero,
+  pkg-config,
+  libdrm,
+  elfutils,
+  xorg,
+  glib,
+  nss,
+  nspr,
+  dbus,
+  at-spi2-atk,
+  cups,
+  gtk3,
+  pango,
+  cairo,
+  mesa,
+  expat,
+  libxkbcommon,
+  eudev,
+  alsa-lib,
+  ncurses5,
+  bzip2,
+  gdbm,
+  libxcrypt-legacy,
+  freetype,
+  gtk2,
+  gdk-pixbuf,
+  fontconfig,
+  libuuid,
+  sqlite,
+
+  # The list of components to install;
+  # Either [ "all" ], [ "default" ], or a custom list of components.
+  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
+  # Note that changing this will also change the `buildInputs` of the derivation.
+  # The default value is not "default" because some of the components in the defualt set are currently broken.
+  components ? [
+    "intel.oneapi.lin.advisor"
+    "intel.oneapi.lin.dpcpp-cpp-compiler"
+    "intel.oneapi.lin.dpcpp_dbg"
+    "intel.oneapi.lin.vtune"
+    "intel.oneapi.lin.mkl.devel"
+  ],
+
+  intel-oneapi,
+
+  # For tests
+  runCommand,
+  libffi,
+  stdenv,
+}:
+intel-oneapi.mkIntelOneApi (fa: {
+  pname = "intel-oneapi-base-toolkit";
+
+  src = fetchurl {
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/3b7a16b3-a7b0-460f-be16-de0d64fa6b1e/intel-oneapi-base-toolkit-2025.2.1.44_offline.sh";
+    hash = "sha256-oVURJZG6uZ3YvYefUuqeakbaVR47ZgWduBV6bS6r5Dk=";
+  };
+
+  versionYear = "2025";
+  versionMajor = "2";
+  versionMinor = "1";
+  versionRel = "44";
+
+  inherit components;
+
+  # Figured out by looking at autoPatchelfHook failure output
+  depsByComponent = rec {
+    advisor = [
+      libdrm
+      zlib
+      gtk2
+      gdk-pixbuf
+      at-spi2-atk
+      glib
+      pango
+      gdk-pixbuf
+      cairo
+      fontconfig
+      glib
+      freetype
+      xorg.libX11
+      xorg.libXxf86vm
+      xorg.libXext
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libXfixes
+      xorg.libXrandr
+      nss
+      dbus
+      cups
+      mesa
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    dpcpp-cpp-compiler = [
+      zlib
+      level-zero
+    ];
+    dpcpp_dbg = [
+      level-zero
+      zlib
+    ];
+    dpcpp-ct = [ zlib ];
+    mpi = [
+      zlib
+      rdma-core
+      libpsm2
+      ucx
+      libuuid
+      numactl
+      level-zero
+      libffi
+    ];
+    pti = [ level-zero ];
+    vtune = [
+      libdrm
+      elfutils
+      zlib
+      xorg.libX11
+      xorg.libXext
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXdamage
+      xorg.libXfixes
+      xorg.libXrandr
+      glib
+      nss
+      dbus
+      at-spi2-atk
+      cups
+      gtk3
+      pango
+      cairo
+      mesa
+      expat
+      libxkbcommon
+      eudev
+      alsa-lib
+      at-spi2-atk
+      ncurses5
+      bzip2
+      libuuid
+      gdbm
+      libxcrypt-legacy
+      sqlite
+      nspr
+    ];
+    mkl = mpi ++ pti;
+  };
+
+  autoPatchelfIgnoreMissingDeps = [
+    # Needs to be dynamically loaded as it depends on the hardware
+    "libcuda.so.1"
+    # All too old, not in nixpkgs anymore
+    "libffi.so.6"
+    "libgdbm.so.4"
+    "libopencl-clang.so.14"
+  ];
+
+  passthru.updateScript = intel-oneapi.mkUpdateScript {
+    inherit (fa) pname;
+    file = "base.nix";
+    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/base-toolkit-download.html?packages=oneapi-toolkit&oneapi-toolkit-os=linux&oneapi-lin=offline";
+  };
+
+  passthru.tests = {
+    mkl-libs = stdenv.mkDerivation {
+      name = "intel-oneapi-test-mkl-libs";
+      unpackPhase = ''
+        cp ${./test.c} test.c
+      '';
+
+      nativeBuildInputs = [
+        pkg-config
+      ];
+      buildInputs = [ intel-oneapi.base ];
+
+      buildPhase = ''
+        # This will fail if no libs with mkl- in their name are found
+        libs="$(pkg-config --list-all | cut -d\  -f1 | grep mkl-)"
+        for lib in $libs; do
+          echo "Testing that the build succeeds with $lib" >&2
+          gcc test.c -o test-with-$lib $(pkg-config --cflags --libs $lib)
+        done
+      '';
+
+      doCheck = true;
+
+      checkPhase = ''
+        for lib in $libs; do
+          echo "Testing that the executable built with $lib runs" >&2
+          ./test-with-$lib
+        done
+      '';
+
+      installPhase = ''
+        touch "$out"
+      '';
+    };
+
+    all-binaries-run = runCommand "intel-oneapi-test-all-binaries-run" { } ''
+      # .*-32: 32-bit executables can't be properly patched by patchelf
+      # IMB-.*: all fail with a weird "bad file descriptor" error
+      # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
+      # gdb-openapi: Python not initialized
+      # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
+      # mpirun: can't find mpiexec.hydra for some reason
+      # sycl-ls, sycl-trace: doesn't respect --help
+      regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
+      export I_MPI_ROOT="${intel-oneapi.base}/mpi/latest"
+      for bin in "${intel-oneapi}"/bin/*; do
+        if [[ "$bin" =~ $regex_skip ]] || [ ! -f "$bin" ] || [[ ! -x "$bin" ]]; then
+          echo "skipping $bin"
+          continue
+        fi
+        echo "trying to run $bin --help or -help"
+        "$bin" --help || "$bin" -help
+      done
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Intel oneAPI Base Toolkit";
+    homepage = "https://software.intel.com/content/www/us/en/develop/tools/oneapi/base-toolkit.html";
+    license = with lib.licenses; [
+      intel-eula
+      issl
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      balsoft
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
new file mode 100644
index 000000000000..217756b9a9c1
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -0,0 +1,188 @@
+{
+  lib,
+  callPackage,
+  stdenv,
+  ncurses5,
+  bc,
+  bubblewrap,
+  autoPatchelfHook,
+  python3,
+  libgcc,
+  glibc,
+  writeShellScript,
+  writeText,
+  writeTextFile,
+
+  # For the updater script
+  writeShellApplication,
+  curl,
+  jq,
+  htmlq,
+  common-updater-scripts,
+  writableTmpDirAsHomeHook,
+}:
+
+{
+  mkIntelOneApi = lib.extendMkDerivation {
+    constructDrv = stdenv.mkDerivation;
+
+    excludeDrvArgNames = [
+      "depsByComponent"
+      "components"
+    ];
+
+    extendDrvArgs =
+      fa:
+      {
+        pname,
+        versionYear,
+        versionMajor,
+        versionMinor,
+        versionRel,
+        src,
+        meta,
+        depsByComponent ? { },
+        postInstall ? "",
+        components ? [ "default" ],
+        ...
+      }@args:
+      let
+        shortName = name: builtins.elemAt (lib.splitString "." name) 3;
+      in
+      {
+        version = "${fa.versionYear}.${fa.versionMajor}.${fa.versionMinor}.${fa.versionRel}";
+
+        nativeBuildInputs = [
+          # Installer wants tput
+          ncurses5
+          # Used to check if there's enough disk space
+          bc
+          bubblewrap
+
+          autoPatchelfHook
+          writableTmpDirAsHomeHook
+        ];
+
+        buildInputs = [
+          # For patchShebangs
+          python3
+        ]
+        # autoPatchelfHook will add these libraries to RPATH as required
+        ++ lib.concatMap (
+          comp:
+          if comp == "all" || comp == "default" then
+            lib.concatLists (builtins.attrValues depsByComponent)
+          else
+            depsByComponent.${shortName comp} or [ ]
+        ) components;
+
+        phases = [
+          "installPhase"
+          "fixupPhase"
+        ];
+
+        # See https://software.intel.com/content/www/us/en/develop/documentation/installation-guide-for-intel-oneapi-toolkits-linux/top/installation/install-with-command-line.html
+        installPhase = ''
+          runHook preInstall
+          # The installer expects that the installation directory is already present
+          mkdir -p "$out"
+
+          # Required for the installer to find libstdc++
+          export LD_LIBRARY_PATH="${lib.makeLibraryPath [ libgcc.lib ]}"
+
+          # The installer is an insane four-stage rube goldberg machine:
+          # 1. Our $src (bash script) unpacks install.sh (bash script)
+          # 2. install.sh unpacks bootstrapper (dylinked binary with hardcoded interpreter in /lib)
+          # 3. bootstrapper unpacks installer (dylinked binary with hardcoded interpreter and libraries in /lib)
+          # 4. installer installs the actual components we need
+          #
+          # While stage 1 allows to "only extract", other stages always try running the next executable down, and remove stuff if they fail.
+          # I'm afraid this is the cleanest solution for now.
+          mkdir -p fhs-root/{lib,lib64}
+          ln -s "${glibc}/lib/"* fhs-root/lib/
+          ln -s "${glibc}/lib/"* fhs-root/lib64/
+          bwrap \
+            --bind fhs-root / \
+            --bind /nix /nix \
+            --ro-bind /bin /bin \
+            --dev /dev \
+            --proc /proc \
+            bash "$src" \
+              -a \
+              --silent \
+              --eula accept \
+              --install-dir "$out" \
+              --components ${lib.concatStringsSep ":" components}
+
+          # Non-reproducible
+          rm -rf "$out"/logs
+          # This contains broken symlinks and doesn't seem to be useful
+          rm -rf "$out"/.toolkit_linking_tool
+
+          ln -s "$out/$versionYear.$versionMajor"/{lib,etc,bin,share,opt} "$out"
+
+          runHook postInstall
+        '';
+      };
+  };
+
+  mkUpdateScript =
+    {
+      pname,
+      downloadPage,
+      file,
+    }:
+    writeShellApplication {
+      name = "update-intel-oneapi";
+      runtimeInputs = [
+        curl
+        jq
+        htmlq
+        common-updater-scripts
+      ];
+      text = ''
+        download_page=${lib.escapeShellArg downloadPage}
+        pname=${lib.escapeShellArg pname}
+        nixpkgs="$(git rev-parse --show-toplevel)"
+        packageDir="$nixpkgs/pkgs/by-name/in/intel-oneapi"
+        file="$packageDir"/${lib.escapeShellArg file}
+
+        echo 'Figuring out the download URL' >&2
+
+        # Intel helpfully gives us a wget command to run so that we can download the toolkit installer, as part of their product page.
+        # This variable will contain that command (wget https://...), we will extract the URL from it.
+        wget_command="$(curl "$download_page" \
+          | htmlq 'code' --text \
+          | grep "wget.*$pname.*sh")"
+
+        regex="wget (.*$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)_offline[.]sh)"
+        if [[ "$wget_command" =~ $regex ]]; then
+            url="''${BASH_REMATCH[1]}"
+            versionYear="''${BASH_REMATCH[2]}"
+            versionMajor="''${BASH_REMATCH[3]}"
+            versionMinor="''${BASH_REMATCH[4]}"
+            versionRel="''${BASH_REMATCH[5]}"
+        else
+            echo "'$wget_command' does not match the expected format $regex" >&2
+            exit 1
+        fi
+
+        if [[ "$(grep 'url =' "$file")" =~ "$url" ]] && [[ "''${BASH_REMATCH[0]}" == "$url" ]]; then
+            echo "The URL is the same ($url), skipping update" >&2
+        else
+            echo "The new download URL is $url, prefetching it to store" >&2
+            hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")"
+        fi
+
+        sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
+        sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
+        sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
+        sed -i "s|versionRel = \".*\";|versionRel = \"$versionRel\";|" "$file"
+        sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
+        sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
+      '';
+    };
+
+  base = callPackage ./base.nix { };
+  hpc = callPackage ./hpc.nix { };
+}
diff --git a/pkgs/development/libraries/intel-oneapi/hpc.nix b/pkgs/development/libraries/intel-oneapi/hpc.nix
new file mode 100644
index 000000000000..181205a0ef76
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/hpc.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  fetchurl,
+
+  # The list of components to install;
+  # Either [ "all" ], [ "default" ], or a custom list of components.
+  # If you want to install all default components plus an extra one, pass [ "default" <your extra components here> ]
+  # Note that changing this will also change the `buildInputs` of the derivation.
+  #
+  # If you want other components listed of the toolkit, consider using intel-oneapi.base instead;
+  # This are specifically the components that are not present there.
+  components ? [
+    "intel.oneapi.lin.dpcpp-cpp-compiler"
+    "intel.oneapi.lin.ifort-compiler"
+    "intel.oneapi.lin.mpi.devel"
+    "intel.oneapi.lin.tbb.devel"
+  ],
+
+  intel-oneapi,
+  zlib,
+  rdma-core,
+  libpsm2,
+  ucx,
+  libuuid,
+  numactl,
+  level-zero,
+  libffi,
+}:
+intel-oneapi.mkIntelOneApi (fa: {
+  pname = "intel-oneapi-hpc-toolkit";
+
+  src = fetchurl {
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/2d2a6686-ff06-44ce-baf0-ab84f8dafa89/intel-oneapi-hpc-toolkit-2025.2.1.44_offline.sh";
+    hash = "sha256-SC0eDu4TGf9bZB8aAX4AnIvguTpP0afOj9JqA63QSPs=";
+  };
+
+  versionYear = "2025";
+  versionMajor = "2";
+  versionMinor = "1";
+  versionRel = "44";
+
+  inherit components;
+
+  depsByComponent = {
+    mpi = [
+      zlib
+      rdma-core
+      libpsm2
+      ucx
+      libuuid
+      numactl
+      level-zero
+      libffi
+    ];
+    pti = [ level-zero ];
+    ifort-compiler = [ ];
+  };
+
+  autoPatchelfIgnoreMissingDeps = [
+    # Needs to be dynamically loaded as it depends on the hardware
+    "libcuda.so.1"
+  ];
+
+  passthru.updateScript = intel-oneapi.mkUpdateScript {
+    inherit (fa) pname;
+    file = "hpc.nix";
+    downloadPage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit-download.html?packages=hpc-toolkit&hpc-toolkit-os=linux&hpc-toolkit-lin=offline";
+  };
+
+  meta = {
+    description = "Intel oneAPI HPC Toolkit";
+    homepage = "https://www.intel.com/content/www/us/en/developer/tools/oneapi/hpc-toolkit.html";
+    license = with lib.licenses; [
+      intel-eula
+      issl
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      balsoft
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/development/libraries/intel-oneapi/test.c b/pkgs/development/libraries/intel-oneapi/test.c
new file mode 100644
index 000000000000..9413ac0c68e9
--- /dev/null
+++ b/pkgs/development/libraries/intel-oneapi/test.c
@@ -0,0 +1,12 @@
+#include <assert.h>
+
+#include <mkl_cblas.h>
+
+int main() {
+  float u[] = {1., 2., 3.};
+  float v[] = {4., 5., 6.};
+
+  float dp = cblas_sdot(3, u, 1, v, 1);
+
+  assert(dp == 32.);
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9caf1068efe..44282037e3d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1912,6 +1912,8 @@ with pkgs;
 
   coreboot-configurator = libsForQt5.callPackage ../tools/misc/coreboot-configurator { };
 
+  intel-oneapi = callPackage ../development/libraries/intel-oneapi { };
+
   sway-unwrapped = callPackage ../by-name/sw/sway-unwrapped/package.nix {
     wlroots = wlroots_0_19;
   };
