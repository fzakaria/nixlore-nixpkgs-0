From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openonload: init at 9.0.2
Date: Wed, 17 Sep 2025 13:25:09 +0000
Message-ID: <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
In-Reply-To: <443738@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738/commits/95c6ad063d2851b645e6099f9722357a14842a14
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openonload/openonload.pc.in |  10 ++
 pkgs/by-name/op/openonload/package.nix      | 158 ++++++++++++++++++++
 2 files changed, 168 insertions(+)
 create mode 100644 pkgs/by-name/op/openonload/openonload.pc.in
 create mode 100644 pkgs/by-name/op/openonload/package.nix

diff --git a/pkgs/by-name/op/openonload/openonload.pc.in b/pkgs/by-name/op/openonload/openonload.pc.in
new file mode 100644
index 000000000000..61a65e06def4
--- /dev/null
+++ b/pkgs/by-name/op/openonload/openonload.pc.in
@@ -0,0 +1,10 @@
+prefix=@dev@
+includedir=${prefix}/include
+libdir=@lib@/lib
+
+Name: openonload
+Description: OpenOnLoad high performance network stack from Solarflare
+URL: http://www.openonload.org/
+Version: @version@
+Cflags: -isystem${includedir}
+Libs: -L${libdir} -Wl,-rpath,${libdir} @dash_l@
diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
new file mode 100644
index 000000000000..bf01d96a6d9c
--- /dev/null
+++ b/pkgs/by-name/op/openonload/package.nix
@@ -0,0 +1,158 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  libpcap,
+  which,
+  libcap,
+  makeWrapper,
+  nix-update-script,
+  perl,
+  libmnl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openonload";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Xilinx-CNS";
+    repo = "onload";
+    rev = "v${version}";
+    hash = "sha256-wyvTtOjD6fwuT2OGGhr10F0Q7hXE97mGREhq7Ns14hw=";
+  };
+
+  nativeBuildInputs = [
+    which
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libcap
+    libpcap
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+    export PATH="$PWD/scripts:$PATH"
+    patchShebangs --build \
+      scripts/ \
+      src/driver/
+    substituteInPlace \
+      scripts/mmaketool \
+      scripts/onload \
+      scripts/onload_build \
+      scripts/onload_install \
+      scripts/shell-fns/fns \
+      scripts/shell-fns/mmake-fns \
+      --replace-fail "/bin/pwd" "${coreutils}/bin/pwd"
+    substituteInPlace \
+      scripts/mmaketool \
+      scripts/onload_install \
+      scripts/sfcaffinity_config \
+      --replace-fail "/bin/ls" "${coreutils}/bin/ls"
+
+    # Disable compiler checks that are disabled for Ubuntu: https://github.com/Xilinx-CNS/onload/blob/713eff9c3a105c51fb062527e01e1663c4e61e28/scripts/mmakebuildtree#L337-L344
+    substituteInPlace scripts/mmakebuildtree \
+    --replace-fail 'W_NO_UNUSED_RESULT=
+    ' ""
+    export W_NO_UNUSED_RESULT=1 W_NO_IGNORED_ATTRIBUTES=1
+
+    # Patch unit tests to be run during check phase
+    substituteInPlace src/tests/onload/{oof,cplane_unit,cplane_sysunit,onload_remote_monitor/internal_tests}/mmake.mk \
+      --replace-fail '/usr/bin/timeout' '${coreutils}/bin/timeout'
+
+    # Honor NIX_BUILD_CORES in onload_build script
+    substituteInPlace scripts/onload_build --replace-fail 'nproc' 'echo "$NIX_BUILD_CORES"'
+    runHook postConfigure
+  '';
+
+  # This only builds the 64 bit libraries, not the kernel module.
+  buildPhase = ''
+    runHook preBuild
+    ./scripts/onload_build --user64
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  nativeCheckInputs = [
+    perl
+  ];
+  checkInputs = [
+    libmnl
+  ];
+  checkPhase = ''
+    runHook preCheck
+    # Build all tests in parallel, the script does it in sequence
+    make -C "$(mmaketool --toppath)/build/$(mmaketool --userbuild)" -j$NIX_BUILD_CORES
+    scripts/run_unit_tests.sh
+    runHook postCheck
+  '';
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    i_prefix=$out scripts/onload_install --nobuild --userfiles --headers \
+      --bindir=/bin \
+      --sbindir=/bin \
+      --usrsbindir=/bin \
+      --libexecdir=/libexec \
+      --includedir=/include \
+      --lib64dir=/lib
+
+    mkdir -p $dev/lib
+    mv -v $out/include $dev
+    mv -v $out/lib/*.a $dev/lib
+    mkdir -p $lib
+    mv -v $out/lib $lib
+
+    substituteInPlace $out/bin/onload --replace-fail "/usr/libexec" "$out/libexec"
+    # This tool looks for libonload.so in environment, point default to the actual library
+    wrapProgram $out/bin/onload \
+      --set-default ONLOAD_PRELOAD $out/lib/libonload.so
+
+    # These scripts assume other binaries from this package are in PATH
+    wrapProgram $out/bin/onload_tcpdump \
+      --prefix PATH : $out/bin
+    wrapProgram $out/bin/orm_webserver \
+      --prefix PATH : $out/bin
+
+    cp -v $(find build/gnu_x86_64/tools -type f -executable -print | grep -v '/debug/' | grep -v '.so$') $out/bin
+    # Capture the test apps for validating performance/host set-up
+    cp -v $(find build/gnu_x86_64/tests/ef_vi -type f -executable -print) $out/bin
+
+    mkdir -p $dev/lib/pkgconfig/
+    export dash_l="-lonload_ext"
+    substituteAll ${./openonload.pc.in} $dev/lib/pkgconfig/openonload.pc
+    export dash_l="-l:libonload_ext.a"
+    substituteAll ${./openonload.pc.in} $dev/lib/pkgconfig/openonload-static.pc
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    # The test apps have a build directory in RPATH, which patchelf can't
+    # remove by default because the required library libefcp.so is there.
+    # By removing the library, patchelf is unblocked from removing the build
+    # directory from RPATH. This doesn't break the binary because the library
+    # is also available from other RPATH entries.
+    rm -v build/gnu_x86_64/lib/cplane/*.so*
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "OpenOnLoad high performance network stack from Solarflare";
+    homepage = "https://www.openonload.org";
+    license = lib.licenses.gpl2;
+    maintainers = with maintainers; [ YorikSar ];
+    # ARM64 build fails, see https://github.com/Xilinx-CNS/onload/issues/253
+    platforms = [ "x86_64-linux" ];
+  };
+}
