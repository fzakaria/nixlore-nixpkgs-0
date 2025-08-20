From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Wed, 20 Aug 2025 18:20:02 +0000
Message-ID: <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345/commits/55e3abc8692b48eecbfbd286fd8fa5b9f65de580
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.17.nix        |  17 ++
 pkgs/development/compilers/go/1.20.nix        |  16 ++
 pkgs/development/compilers/go/1.22.nix        |  16 ++
 pkgs/development/compilers/go/1.24.nix        | 213 ++---------------
 pkgs/development/compilers/go/1.25.nix        | 216 ++----------------
 pkgs/development/compilers/go/binary.nix      |   7 +-
 .../development/compilers/go/bootstrap121.nix |  27 ---
 .../development/compilers/go/bootstrap122.nix |  12 -
 pkgs/development/compilers/go/generic.nix     | 200 ++++++++++++++++
 pkgs/development/compilers/go/print-hashes.sh |   2 +-
 10 files changed, 300 insertions(+), 426 deletions(-)
 create mode 100644 pkgs/development/compilers/go/1.17.nix
 create mode 100644 pkgs/development/compilers/go/1.20.nix
 create mode 100644 pkgs/development/compilers/go/1.22.nix
 delete mode 100644 pkgs/development/compilers/go/bootstrap121.nix
 create mode 100644 pkgs/development/compilers/go/generic.nix

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
new file mode 100644
index 000000000000..b9ca4e020279
--- /dev/null
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -0,0 +1,17 @@
+{
+  gccgo,
+  fetchurl,
+  buildPackages,
+}:
+
+let
+  version = "1.17.13";
+in
+buildPackages.callPackage ./generic.nix {
+  version = "1.17.13";
+  bootstrap = gccgo;
+  src = fetchurl {
+    url = "https://go.dev/dl/go${version}.src.tar.gz";
+    hash = "sha256-oaSLI6+yBvlee7qpuJjZZfkIJvbx0fwMHXhK2gzTAP0=";
+  };
+}
diff --git a/pkgs/development/compilers/go/1.20.nix b/pkgs/development/compilers/go/1.20.nix
new file mode 100644
index 000000000000..647bc9dc24a7
--- /dev/null
+++ b/pkgs/development/compilers/go/1.20.nix
@@ -0,0 +1,16 @@
+{
+  buildPackages,
+  fetchurl,
+}:
+
+let
+  bootstrap = buildPackages.callPackage ./1.17.nix { };
+  version = "1.20.14";
+in
+buildPackages.callPackage ./generic.nix {
+  inherit bootstrap version;
+  src = fetchurl {
+    url = "https://go.dev/dl/go${version}.src.tar.gz";
+    hash = "sha256-Gu8yGg4+OLfpHS1+tkBAZmyr3Md9OD3jyVItDWm2f04=";
+  };
+}
diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
new file mode 100644
index 000000000000..01fe52f4fa63
--- /dev/null
+++ b/pkgs/development/compilers/go/1.22.nix
@@ -0,0 +1,16 @@
+{
+  buildPackages,
+  fetchurl,
+}:
+
+let
+  bootstrap = buildPackages.callPackage ./1.20.nix { };
+  version = "1.22.12";
+in
+buildPackages.callPackage ./generic.nix {
+  inherit bootstrap version;
+  src = fetchurl {
+    url = "https://go.dev/dl/go${version}.src.tar.gz";
+    hash = "sha256-ASp+HzfzYsCRjB36MzRFisLaFijEuc9NnKAtuYbhfXE=";
+  };
+}
diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index 8de4b3ce48ae..1c6eaadbc6a2 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -1,203 +1,34 @@
 {
-  lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
-  tzdata,
-  replaceVars,
-  iana-etc,
-  mailcap,
   buildPackages,
-  pkgsBuildTarget,
-  targetPackages,
   buildGo124Module,
-  callPackage,
 }:
 
 let
-  goBootstrap = buildPackages.callPackage ./bootstrap122.nix { };
-
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
+  goPlatform =
+    with stdenvNoCC.hostPlatform.go;
+    "${GOOS}-${if GOARCH == "arm" then "armv6l" else GOARCH}";
+  # Bootstrap from source on platforms that support it(not Darwin, FreeBSD, or Loongarch64)
+  bootstrap =
+    if
+      (
+        !stdenvNoCC.hostPlatform.isDarwin
+        && !stdenvNoCC.hostPlatform.isFreeBSD
+        && goPlatform != "linux-loong64"
+      )
+    then
+      buildPackages.callPackage ./1.22.nix { }
+    else
+      buildPackages.callPackage ./bootstrap122.nix { };
 
-  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "go";
   version = "1.24.12";
-
+in
+buildPackages.callPackage ./generic.nix {
+  inherit bootstrap version;
+  buildGoModule = buildGo124Module;
   src = fetchurl {
-    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
+    url = "https://go.dev/dl/go${version}.src.tar.gz";
     hash = "sha256-+6LdZht757NNa9F+2S9BxEpeBZU62BqzS07HgOXn3EE=";
   };
-
-  strictDeps = true;
-  buildInputs =
-    [ ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
-
-  depsBuildTarget = lib.optional isCross targetCC;
-
-  depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  patches = [
-    (replaceVars ./iana-etc-1.17.patch {
-      iana = iana-etc;
-    })
-    # Patch the mimetype database location which is missing on NixOS.
-    # but also allow static binaries built with NixOS to run outside nix
-    (replaceVars ./mailcap-1.17.patch {
-      inherit mailcap;
-    })
-    # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
-    # that run outside a nix server
-    (replaceVars ./tzdata-1.19.patch {
-      inherit tzdata;
-    })
-    ./remove-tools-1.11.patch
-    ./go_no_vendor_checks-1.23.patch
-    ./go-env-go_ldso.patch
-  ];
-
-  env = {
-    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
-    # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
-    # Go will nevertheless build a for host system that we will copy over in
-    # the install phase.
-    GOHOSTOS = stdenv.buildPlatform.go.GOOS;
-    GOHOSTARCH = stdenv.buildPlatform.go.GOARCH;
-
-    GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-    # Wasi does not support CGO
-    # ppc64/linux CGO is incomplete/borked, and will likely not receive any further improvements
-    # https://github.com/golang/go/issues/8912
-    # https://github.com/golang/go/issues/13192
-    CGO_ENABLED =
-      if
-        (
-          stdenv.targetPlatform.isWasi
-          || (stdenv.targetPlatform.isPower64 && stdenv.targetPlatform.isBigEndian)
-        )
-      then
-        0
-      else
-        1;
-
-    GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
-  }
-  // lib.optionalAttrs isCross {
-    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
-    # to be different from CC/CXX
-    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
-    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    export GOCACHE=$TMPDIR/go-cache
-    if [ -f "$NIX_CC/nix-support/dynamic-linker" ]; then
-      export GO_LDSO=$(cat $NIX_CC/nix-support/dynamic-linker)
-    fi
-
-    export PATH=$(pwd)/bin:$PATH
-
-    ${lib.optionalString isCross ''
-      # Independent from host/target, CC should produce code for the building system.
-      # We only set it when cross-compiling.
-      export CC=${buildPackages.stdenv.cc}/bin/cc
-      # Prefer external linker for cross when CGO is supported, since
-      # we haven't taught go's internal linker to pick the correct ELF
-      # interpreter for cross
-      # When CGO is not supported we rely on static binaries being built
-      # since they don't need an ELF interpreter
-      export GO_EXTLINK_ENABLED=${toString finalAttrs.env.CGO_ENABLED}
-    ''}
-    ulimit -a
-
-    pushd src
-    ./make.bash
-    popd
-    runHook postBuild
-  '';
-
-  preInstall = ''
-    # Contains the wrong perl shebang when cross compiling,
-    # since it is not used for anything we can deleted as well.
-    rm src/regexp/syntax/make_perl_groups.pl
-  ''
-  + (
-    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
-      ''
-        mv bin/*_*/* bin
-        rmdir bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
-          ''
-        }
-      ''
-    else
-      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
-        rm -rf bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH} pkg/tool/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH}
-          ''
-        }
-      ''
-  );
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/go
-    cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
-    mkdir -p $out/bin
-    ln -s $out/share/go/bin/* $out/bin
-    runHook postInstall
-  '';
-
-  disallowedReferences = [ goBootstrap ];
-
-  passthru = {
-    inherit goBootstrap;
-    tests = callPackage ./tests.nix {
-      go = finalAttrs.finalPackage;
-      buildGoModule = buildGo124Module;
-    };
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
-    description = "Go Programming language";
-    homepage = "https://go.dev/";
-    license = lib.licenses.bsd3;
-    teams = [ lib.teams.golang ];
-    platforms =
-      lib.platforms.darwin ++ lib.platforms.linux ++ lib.platforms.wasi ++ lib.platforms.freebsd;
-    badPlatforms = [
-      # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
-      # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
-      # https://github.com/golang/go/issues/19074 - Dropped support for big-endian POWER < 8, with community pushback
-      # https://github.com/golang/go/issues/73349 - upstream will not accept submissions to fix this
-      "powerpc64-linux"
-    ];
-    mainProgram = "go";
-  };
-})
+}
diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index d5145a08bf0e..7f32598050e3 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -1,204 +1,32 @@
 {
-  lib,
-  stdenv,
   fetchurl,
-  tzdata,
-  replaceVars,
-  iana-etc,
-  mailcap,
   buildPackages,
-  pkgsBuildTarget,
-  targetPackages,
-  # for testing
   buildGo125Module,
-  callPackage,
+  stdenvNoCC,
 }:
-
 let
-  goBootstrap = buildPackages.callPackage ./bootstrap122.nix { };
-
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
-
-  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "go";
+  goPlatform =
+    with stdenvNoCC.hostPlatform.go;
+    "${GOOS}-${if GOARCH == "arm" then "armv6l" else GOARCH}";
+  # Bootstrap from source on platforms that support it(not Darwin, FreeBSD, or Loongarch64)
+  bootstrap =
+    if
+      (
+        !stdenvNoCC.hostPlatform.isDarwin
+        && !stdenvNoCC.hostPlatform.isFreeBSD
+        && goPlatform != "linux-loong64"
+      )
+    then
+      buildPackages.callPackage ./1.22.nix { }
+    else
+      buildPackages.callPackage ./bootstrap122.nix { };
   version = "1.25.6";
-
+in
+buildPackages.callPackage ./generic.nix {
+  inherit bootstrap version;
+  buildGoModule = buildGo125Module;
   src = fetchurl {
-    url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
+    url = "https://go.dev/dl/go${version}.src.tar.gz";
     hash = "sha256-WMv3ceRNdt5vVtGeM7d9dFoeSJNAkih15GWFuXXCsFk=";
   };
-
-  strictDeps = true;
-  buildInputs =
-    [ ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
-
-  depsBuildTarget = lib.optional isCross targetCC;
-
-  depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  patches = [
-    (replaceVars ./iana-etc-1.25.patch {
-      iana = iana-etc;
-    })
-    # Patch the mimetype database location which is missing on NixOS.
-    # but also allow static binaries built with NixOS to run outside nix
-    (replaceVars ./mailcap-1.17.patch {
-      inherit mailcap;
-    })
-    # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
-    # that run outside a nix server
-    (replaceVars ./tzdata-1.19.patch {
-      inherit tzdata;
-    })
-    ./remove-tools-1.11.patch
-    ./go_no_vendor_checks-1.23.patch
-    ./go-env-go_ldso.patch
-  ];
-
-  env = {
-    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
-    # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
-    # Go will nevertheless build a for host system that we will copy over in
-    # the install phase.
-    GOHOSTOS = stdenv.buildPlatform.go.GOOS;
-    GOHOSTARCH = stdenv.buildPlatform.go.GOARCH;
-
-    GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-    # Wasi does not support CGO
-    # ppc64/linux CGO is incomplete/borked, and will likely not receive any further improvements
-    # https://github.com/golang/go/issues/8912
-    # https://github.com/golang/go/issues/13192
-    CGO_ENABLED =
-      if
-        (
-          stdenv.targetPlatform.isWasi
-          || (stdenv.targetPlatform.isPower64 && stdenv.targetPlatform.isBigEndian)
-        )
-      then
-        0
-      else
-        1;
-
-    GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
-  }
-  // lib.optionalAttrs isCross {
-    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
-    # to be different from CC/CXX
-    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
-    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    export GOCACHE=$TMPDIR/go-cache
-    if [ -f "$NIX_CC/nix-support/dynamic-linker" ]; then
-      export GO_LDSO=$(cat $NIX_CC/nix-support/dynamic-linker)
-    fi
-
-    export PATH=$(pwd)/bin:$PATH
-
-    ${lib.optionalString isCross ''
-      # Independent from host/target, CC should produce code for the building system.
-      # We only set it when cross-compiling.
-      export CC=${buildPackages.stdenv.cc}/bin/cc
-      # Prefer external linker for cross when CGO is supported, since
-      # we haven't taught go's internal linker to pick the correct ELF
-      # interpreter for cross
-      # When CGO is not supported we rely on static binaries being built
-      # since they don't need an ELF interpreter
-      export GO_EXTLINK_ENABLED=${toString finalAttrs.env.CGO_ENABLED}
-    ''}
-    ulimit -a
-
-    pushd src
-    ./make.bash
-    popd
-    runHook postBuild
-  '';
-
-  preInstall = ''
-    # Contains the wrong perl shebang when cross compiling,
-    # since it is not used for anything we can deleted as well.
-    rm src/regexp/syntax/make_perl_groups.pl
-  ''
-  + (
-    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
-      ''
-        mv bin/*_*/* bin
-        rmdir bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
-          ''
-        }
-      ''
-    else
-      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
-        rm -rf bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH} pkg/tool/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH}
-          ''
-        }
-      ''
-  );
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/go
-    cp -a bin pkg src lib misc api doc go.env VERSION $out/share/go
-    mkdir -p $out/bin
-    ln -s $out/share/go/bin/* $out/bin
-    runHook postInstall
-  '';
-
-  disallowedReferences = [ goBootstrap ];
-
-  passthru = {
-    inherit goBootstrap;
-    tests = callPackage ./tests.nix {
-      go = finalAttrs.finalPackage;
-      buildGoModule = buildGo125Module;
-    };
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
-    description = "Go Programming language";
-    homepage = "https://go.dev/";
-    license = lib.licenses.bsd3;
-    teams = [ lib.teams.golang ];
-    platforms =
-      lib.platforms.darwin ++ lib.platforms.linux ++ lib.platforms.wasi ++ lib.platforms.freebsd;
-    badPlatforms = [
-      # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
-      # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
-      # https://github.com/golang/go/issues/19074 - Dropped support for big-endian POWER < 8, with community pushback
-      # https://github.com/golang/go/issues/73349 - upstream will not accept submissions to fix this
-      "powerpc64-linux"
-    ];
-    mainProgram = "go";
-  };
-})
+}
diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 2e02355dceec..a28eca13802a 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -34,7 +34,11 @@ stdenv.mkDerivation {
     homepage = "https://go.dev/";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.golang ];
-    platforms = lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.linux;
+    # These are the platforms that do not have full from-source bootstrap support.
+    # Darwin does not have gccgo support, and modern versions do not support 1.4, which would be required for non-gccgo bootstrapping.
+    # FreeBSD is reported to not compile versions needed for full source bootstrap.
+    # Loongarch64 is only known to work well with go 1.21+, so we cannot reliably bootstrap it.
+    platforms = lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.loongarch64;
     badPlatforms = [
       # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
       # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
@@ -42,5 +46,6 @@ stdenv.mkDerivation {
       # https://github.com/golang/go/issues/73349 - upstream will not accept submissions to fix this
       "powerpc64-linux"
     ];
+    mainProgram = "go";
   };
 }
diff --git a/pkgs/development/compilers/go/bootstrap121.nix b/pkgs/development/compilers/go/bootstrap121.nix
deleted file mode 100644
index d9b4fa9a14f8..000000000000
--- a/pkgs/development/compilers/go/bootstrap121.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ callPackage }:
-callPackage ./binary.nix {
-  version = "1.21.0";
-  hashes = {
-    # Use `print-hashes.sh ${version}` to generate the list below
-    darwin-amd64 = "b314de9f704ab122c077d2ec8e67e3670affe8865479d1f01991e7ac55d65e70";
-    darwin-arm64 = "3aca44de55c5e098de2f406e98aba328898b05d509a2e2a356416faacf2c4566";
-    freebsd-386 = "312a0065714a50862af714e7a5b3fbbd70fe68f905ffb9bcc56d42eadf6bffab";
-    freebsd-amd64 = "b8eaa36654625df799654f77f4af0ea7bd9e5e760ebe86e68fe7c484748ae995";
-    freebsd-arm64 = "bca5be1a9934fc522cb1a2e4849bb9f12ee6b480b48949e36a4dfb8e755a4b25";
-    freebsd-armv6l = "f4c9c91fa9c37d6d6b7644f3f6b67167b2a44bd48c0cba1d2a5ff5fd50ceb364";
-    freebsd-riscv64 = "45b99a9884dcd0dd4c8e4c0f99a4dc2901b8e9628dd8091ae5c0620afd536f0a";
-    linux-386 = "0e6f378d9b072fab0a3d9ff4d5e990d98487d47252dba8160015a61e6bd0bcba";
-    linux-amd64 = "d0398903a16ba2232b389fb31032ddf57cac34efda306a0eebac34f0965a0742";
-    linux-arm64 = "f3d4548edf9b22f26bbd49720350bbfe59d75b7090a1a2bff1afad8214febaf3";
-    linux-armv6l = "e377a0004957c8c560a3ff99601bce612330a3d95ba3b0a2ae144165fc87deb1";
-    linux-loong64 = "e484cdc55221f7e7853666ed4f0ef462eef46b52253f84df60a7b908416060cb";
-    linux-mips = "6311d8ccd6ff9ce3cc8ecc72017d651d23e7325943fa72f4b65cd750be8aacd8";
-    linux-mips64 = "6d9cb425dc61f60bff41e2dec873abbcc5b8dbd1d32997f994d707b662f3c363";
-    linux-mips64le = "92f7933d997c589b4f506c6b3cc5b27ff43b294c3a2d40bf4d7eeaf375f92afb";
-    linux-mipsle = "9bb9f938457411042074a57284d40a086e63f7778f86e1632e018bbc38948c92";
-    linux-ppc64 = "e34dcc1df804bf8bac035ace3304f23696a9138a79a398dce981d89072d3ae23";
-    linux-ppc64le = "e938ffc81d8ebe5efc179240960ba22da6a841ff05d5cab7ce2547112b14a47f";
-    linux-riscv64 = "87b21c06573617842ca9e00b954bc9f534066736a0778eae594ac54b45a9e8b7";
-    linux-s390x = "be7338df8e5d5472dfa307b0df2b446d85d001b0a2a3cdb1a14048d751b70481";
-  };
-}
diff --git a/pkgs/development/compilers/go/bootstrap122.nix b/pkgs/development/compilers/go/bootstrap122.nix
index ddd2632282d0..b7cceb12ea50 100644
--- a/pkgs/development/compilers/go/bootstrap122.nix
+++ b/pkgs/development/compilers/go/bootstrap122.nix
@@ -10,18 +10,6 @@ callPackage ./binary.nix {
     freebsd-arm64 = "f56d3b2d26acd9e720f8be503d92bb7bb5d921462ff7c92463d0fa550507ed93";
     freebsd-armv6l = "dac691ce62ac6b9c78f45a0058d7656abedbe5665b3d49910cbd6ba12e20c2fb";
     freebsd-riscv64 = "d147c0c8faaffed65240f3b4fe5e44e573928827b9292fb873c9712d567fa986";
-    linux-386 = "40d4c297bc2e964e9c96fe79bb323dce79b77b8b103fc7cc52e0a87c7849890f";
-    linux-amd64 = "4fa4f869b0f7fc6bb1eb2660e74657fbf04cdd290b5aef905585c86051b34d43";
-    linux-arm64 = "fd017e647ec28525e86ae8203236e0653242722a7436929b1f775744e26278e7";
-    linux-armv6l = "bcd678461bb74cda217fb5aa3cc914b2021be6d828f0c6fb4e3a36c3d7312acb";
     linux-loong64 = "ef1644676782354369210ed6cd839ff872de886c38f287d29ac69377928edec1";
-    linux-mips = "993c685dad0a59f9f15f76a2eb9146f741ef36d808f38985bc6748b38000746d";
-    linux-mips64 = "d8aa3dea17e0175d6a57dfdf9b3b29a911ebe8c5ddbefd808eab61a842c00229";
-    linux-mips64le = "2d473895f9c1dc8c86d51eb13f8ca49b7eea46010759fd71efed3eecacf5335b";
-    linux-mipsle = "d4ba5f6215643a1d64dc159869663f71dd339598e99678e97e1c5300bb46d46d";
-    linux-ppc64 = "ab0b6dc2aa1096f256224398d4a34eac5257289146cdc2f3a62b9fc17709a3c5";
-    linux-ppc64le = "9573d30003b0796717a99d9e2e96c48fddd4fc0f29d840f212c503b03d7de112";
-    linux-riscv64 = "f03a084aabc812fdc15b29acd5e1ee18e13b3c80be22aec43990119afcaf4947";
-    linux-s390x = "e1b20935cc790fdc4c48c0e3e6dd11be57ac09e4eb302ba2cdf146276468b346";
   };
 }
diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
new file mode 100644
index 000000000000..e0a8d83ed75e
--- /dev/null
+++ b/pkgs/development/compilers/go/generic.nix
@@ -0,0 +1,200 @@
+{
+  lib,
+  stdenv,
+  apple-sdk_15,
+  tzdata,
+  replaceVars,
+  iana-etc,
+  mailcap,
+  buildPackages,
+  pkgsBuildTarget,
+  targetPackages,
+  testers,
+  skopeo,
+  buildGoModule,
+  bootstrap,
+  version,
+  src,
+}:
+
+let
+  skopeoTest = skopeo.override { inherit buildGoModule; };
+
+  # We need a target compiler which is still runnable at build time,
+  # to handle the cross-building case where build != host == target
+  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
+
+  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit version src;
+  pname = "go";
+
+  strictDeps = true;
+  buildInputs =
+    [ ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
+    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
+
+  depsTargetTargetPropagated =
+    lib.optionals (stdenv.targetPlatform.isDarwin && lib.versions.minor version >= "25")
+      [
+        apple-sdk_15
+      ];
+
+  depsBuildTarget = lib.optional isCross targetCC;
+
+  depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  patches = [
+    # These are always added since every version we have is 1.17+
+    ./remove-tools-1.11.patch
+    # Patch the mimetype database location which is missing on NixOS.
+    # but also allow static binaries built with NixOS to run outside nix
+    (replaceVars ./mailcap-1.17.patch {
+      inherit mailcap;
+    })
+  ]
+
+  # prepend the nix path to the zoneinfo files but also leave the original value for static binaries
+  # that run outside a nix server
+  # Only applied on 1.19+
+  ++ lib.optional (lib.versions.minor version >= "19") (
+    replaceVars ./tzdata-1.19.patch {
+      inherit tzdata;
+    }
+  )
+  # Only applied on 1.23+
+  ++ lib.optional (lib.versions.minor version >= "23") ./go_no_vendor_checks-1.23.patch
+  # Only applied on 1.25+
+  ++ lib.optional (lib.versions.minor version >= "25") (
+    replaceVars ./iana-etc-1.25.patch {
+      iana = iana-etc;
+    }
+  )
+  # Should only be applied below 1.25, as it has a corresponding 1.25+ patch above.
+  ++ lib.optional (lib.versions.minor version < "25") (
+    replaceVars ./iana-etc-1.17.patch {
+      iana = iana-etc;
+    }
+  );
+
+  inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
+  # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
+  # Go will nevertheless build a for host system that we will copy over in
+  # the install phase.
+  GOHOSTOS = stdenv.buildPlatform.go.GOOS;
+  GOHOSTARCH = stdenv.buildPlatform.go.GOARCH;
+
+  # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
+  # to be different from CC/CXX
+  CC_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}cc" else null;
+  CXX_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}c++" else null;
+
+  GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
+  # Wasi does not support CGO
+  CGO_ENABLED = if stdenv.targetPlatform.isWasi then 0 else 1;
+
+  # GCC Bootstraps fail with /share/go appended because the path does not exist.
+  GOROOT_BOOTSTRAP =
+    if (bootstrap.meta.mainProgram == "gccgo") then "${bootstrap}/" else "${bootstrap}/share/go";
+
+  buildPhase = ''
+    runHook preBuild
+    export GOCACHE=$TMPDIR/go-cache
+
+    export PATH=$(pwd)/bin:$PATH
+
+    ${lib.optionalString isCross ''
+      # Independent from host/target, CC should produce code for the building system.
+      # We only set it when cross-compiling.
+      export CC=${buildPackages.stdenv.cc}/bin/cc
+    ''}
+    ulimit -a
+
+    pushd src
+    ./make.bash
+    popd
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    # Contains the wrong perl shebang when cross compiling,
+    # since it is not used for anything we can deleted as well.
+    rm src/regexp/syntax/make_perl_groups.pl
+  ''
+  + (
+    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
+      ''
+        mv bin/*_*/* bin
+        rmdir bin/*_*
+        ${lib.optionalString
+          (!(finalAttrs.GOHOSTARCH == finalAttrs.GOARCH && finalAttrs.GOOS == finalAttrs.GOHOSTOS))
+          ''
+            rm -rf pkg/${finalAttrs.GOHOSTOS}_${finalAttrs.GOHOSTARCH} pkg/tool/${finalAttrs.GOHOSTOS}_${finalAttrs.GOHOSTARCH}
+          ''
+        }
+      ''
+    else
+      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
+        rm -rf bin/*_*
+        ${lib.optionalString
+          (!(finalAttrs.GOHOSTARCH == finalAttrs.GOARCH && finalAttrs.GOOS == finalAttrs.GOHOSTOS))
+          ''
+            rm -rf pkg/${finalAttrs.GOOS}_${finalAttrs.GOARCH} pkg/tool/${finalAttrs.GOOS}_${finalAttrs.GOARCH}
+          ''
+        }
+      ''
+  );
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/go
+    cp -a bin pkg src lib misc api doc VERSION $out/share/go
+    # The go.env file was introduced with 1.21, so don't try to copy it on earlier versions
+    ${lib.optionalString (lib.versions.minor version >= "21") "cp -a go.env $out/share/go"}
+
+    mkdir -p $out/bin
+    ln -s $out/share/go/bin/* $out/bin
+    runHook postInstall
+  '';
+
+  disallowedReferences = [ bootstrap ];
+
+  passthru = {
+    inherit bootstrap skopeoTest;
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "go version";
+        version = "go${finalAttrs.version}";
+      };
+    }
+    # Skopeo has a minimum version of 1.23.3, so we only run the test
+    # with versions higher than that.
+    // lib.optionalAttrs (lib.versions.minor version >= "23") {
+      skopeo = testers.testVersion { package = skopeoTest; };
+    };
+  };
+
+  meta = with lib; {
+    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
+    description = "Go Programming language";
+    homepage = "https://go.dev/";
+    license = licenses.bsd3;
+    teams = [ teams.golang ];
+    platforms = platforms.darwin ++ platforms.linux ++ platforms.wasi ++ platforms.freebsd;
+    badPlatforms = [
+      # Support for big-endian POWER < 8 was dropped in 1.9, but POWER8 users have less of a reason to run in big-endian mode than pre-POWER8 ones
+      # So non-LE ppc64 is effectively unsupported, and Go SIGILLs on affordable ppc64 hardware
+      # https://github.com/golang/go/issues/19074 - Dropped support for big-endian POWER < 8, with community pushback
+      # https://github.com/golang/go/issues/73349 - upstream will not accept submissions to fix this
+      "powerpc64-linux"
+    ];
+    mainProgram = "go";
+  };
+})
diff --git a/pkgs/development/compilers/go/print-hashes.sh b/pkgs/development/compilers/go/print-hashes.sh
index bd35b0b69f66..599baacca9cb 100755
--- a/pkgs/development/compilers/go/print-hashes.sh
+++ b/pkgs/development/compilers/go/print-hashes.sh
@@ -13,4 +13,4 @@ fi
 
 curl -s "${BASEURL}?mode=json&include=all" |
   jq '.[] | select(.version == "go'"${VERSION}"'")' |
-  jq -r '.files[] | select(.kind == "archive" and (.os == "linux" or .os == "darwin" or .os == "freebsd")) | (.os + "-" + .arch + " = \"" + .sha256 + "\";")'
+  jq -r '.files[] | select(.kind == "archive" and ( .os == "darwin" or .os == "freebsd" or .arch == "loong64")) | (.os + "-" + .arch + " = \"" + .sha256 + "\";")'
