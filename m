From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] flutterPackages-source: drop
Date: Fri, 14 Aug 2026 07:15:30 +0000
Message-ID: <552567.patch.6188b7af000b@nixpkgs.nixlore.dev>
In-Reply-To: <552567@nixpkgs.nixlore.dev>
References: <552567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552567/commits/6188b7af000be93baa426ba048766b2b032b5b8c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/default.nix |  11 -
 .../compilers/flutter/engine/constants.nix    |  48 ---
 .../compilers/flutter/engine/dart.nix         |  12 -
 .../compilers/flutter/engine/default.nix      |  81 ----
 .../compilers/flutter/engine/package.nix      | 389 ------------------
 .../compilers/flutter/engine/source.nix       | 103 -----
 .../compilers/flutter/engine/tools.nix        |  65 ++-
 .../development/compilers/flutter/flutter.nix |  39 +-
 .../flutter/update/get-engine-hashes.nix.in   |  36 --
 .../update/get-engine-swiftshader.nix.in      |  10 -
 .../compilers/flutter/update/update.py        |  91 +---
 .../compilers/flutter/versions/3_29/data.json |  12 -
 .../compilers/flutter/versions/3_32/data.json |  12 -
 .../compilers/flutter/versions/3_35/data.json |  12 -
 .../compilers/flutter/versions/3_38/data.json |  12 -
 .../compilers/flutter/versions/3_41/data.json |  12 -
 .../compilers/flutter/versions/3_44/data.json |  12 -
 .../development/compilers/flutter/wrapper.nix |   8 +-
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   3 -
 20 files changed, 70 insertions(+), 899 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/engine/constants.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/dart.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/package.nix
 delete mode 100644 pkgs/development/compilers/flutter/engine/source.nix
 delete mode 100644 pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 2c886bf529fc..59453eb93b8d 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -1,5 +1,4 @@
 {
-  useNixpkgsEngine ? false,
   callPackage,
   fetchzip,
   fetchFromGitHub,
@@ -22,10 +21,6 @@ let
     {
       version,
       engineVersion,
-      engineSwiftShaderHash,
-      engineSwiftShaderRev,
-      engineHashes,
-      enginePatches,
       dartVersion,
       flutterHash,
       dartHash,
@@ -39,14 +34,9 @@ let
         inherit
           version
           engineVersion
-          engineSwiftShaderRev
-          engineSwiftShaderHash
-          engineHashes
-          enginePatches
           patches
           pubspecLock
           artifactHashes
-          useNixpkgsEngine
           channel
           ;
 
@@ -123,7 +113,6 @@ let
         mkFlutter (
           {
             patches = (getPatches ./patches) ++ (getPatches (versionDir + "/patches"));
-            enginePatches = (getPatches ./engine/patches) ++ (getPatches (versionDir + "/engine/patches"));
           }
           // data
         )
diff --git a/pkgs/development/compilers/flutter/engine/constants.nix b/pkgs/development/compilers/flutter/engine/constants.nix
deleted file mode 100644
index 768f103e849f..000000000000
--- a/pkgs/development/compilers/flutter/engine/constants.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, platform }:
-let
-  self = {
-    os =
-      if platform.isLinux then
-        "linux"
-      else if platform.isDarwin then
-        "macos"
-      else if platform.isWindows then
-        "windows"
-      else
-        throw "Unsupported OS \"${platform.parsed.kernel.name}\"";
-
-    alt-os = if platform.isDarwin then "mac" else self.os;
-
-    arch =
-      if platform.isx86_64 then
-        "amd64"
-      else if platform.isx86 && platform.is32bit then
-        "386"
-      else if platform.isAarch64 then
-        "arm64"
-      else if platform.isMips && platform.parsed.cpu.significantByte == "littleEndian" then
-        "mipsle"
-      else if platform.isMips64 then
-        "mips64${lib.optionalString (platform.parsed.cpu.significantByte == "littleEndian") "le"}"
-      else if platform.isPower64 then
-        "ppc64${lib.optionalString (platform.parsed.cpu.significantByte == "littleEndian") "le"}"
-      else if platform.isS390x then
-        "s390x"
-      else if platform.isRiscV64 then
-        "riscv64"
-      else
-        throw "Unsupported CPU \"${platform.parsed.cpu.name}\"";
-
-    alt-arch =
-      if platform.isx86_64 then
-        "x64"
-      else if platform.isAarch64 then
-        "arm64"
-      else
-        platform.parsed.cpu.name;
-
-    platform = "${self.os}-${self.arch}";
-    alt-platform = "${self.os}-${self.alt-arch}";
-  };
-in
-self
diff --git a/pkgs/development/compilers/flutter/engine/dart.nix b/pkgs/development/compilers/flutter/engine/dart.nix
deleted file mode 100644
index 4846392aa8ba..000000000000
--- a/pkgs/development/compilers/flutter/engine/dart.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ engine, runCommand }:
-runCommand "flutter-engine-${engine.version}-dart"
-  {
-    version = engine.dartSdkVersion;
-
-    meta = engine.meta // {
-      description = "Dart SDK compiled from the Flutter Engine";
-    };
-  }
-  ''
-    ln --symbolic ${engine}/out/${engine.outName}/dart-sdk $out
-  ''
diff --git a/pkgs/development/compilers/flutter/engine/default.nix b/pkgs/development/compilers/flutter/engine/default.nix
deleted file mode 100644
index ca6684d00e9e..000000000000
--- a/pkgs/development/compilers/flutter/engine/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  callPackage,
-  dartSdkVersion,
-  flutterVersion,
-  swiftshaderHash,
-  swiftshaderRev,
-  version,
-  hashes,
-  url,
-  patches,
-  runtimeModes,
-  lib,
-  stdenv,
-  ...
-}@args:
-let
-  mainRuntimeMode = args.mainRuntimeMode or builtins.elemAt runtimeModes 0;
-  altRuntimeMode = args.altRuntimeMode or builtins.elemAt runtimeModes 1;
-
-  runtimeModesBuilds = lib.genAttrs runtimeModes (
-    runtimeMode:
-    callPackage ./package.nix {
-      inherit
-        dartSdkVersion
-        flutterVersion
-        swiftshaderHash
-        swiftshaderRev
-        version
-        hashes
-        url
-        patches
-        runtimeMode
-        ;
-      isOptimized = args.isOptimized or runtimeMode != "debug";
-    }
-  );
-in
-stdenv.mkDerivation (
-  {
-    pname = "flutter-engine";
-    inherit url runtimeModes altRuntimeMode;
-    inherit (runtimeModesBuilds.${mainRuntimeMode}) version src meta;
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    dontUnpack = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir --parents $out/out
-    ''
-    + lib.concatMapStrings (
-      runtimeMode:
-      let
-        runtimeModeBuild = runtimeModesBuilds.${runtimeMode};
-        runtimeModeOut = runtimeModeBuild.outName;
-      in
-      ''
-        ln --symbolic --force ${runtimeModeBuild}/out/${runtimeModeOut} $out/out/${runtimeModeOut}
-      ''
-    ) runtimeModes
-    + ''
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit (runtimeModesBuilds.${mainRuntimeMode})
-        dartSdkVersion
-        isOptimized
-        runtimeMode
-        outName
-        dart
-        swiftshader
-        ;
-    };
-  }
-  // runtimeModesBuilds
-)
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
deleted file mode 100644
index 9c3fc0d2bb43..000000000000
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ /dev/null
@@ -1,389 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchurl,
-  bash,
-  symlinkJoin,
-  darwin,
-  clang,
-  tools ? callPackage ./tools.nix {
-    inherit (stdenv)
-      hostPlatform
-      buildPlatform
-      ;
-  },
-  stdenv,
-  dart,
-  fetchgit,
-  llvmPackages,
-  patchelf,
-  gn,
-  openbox,
-  xorg-server,
-  libxxf86vm,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxinerama,
-  libxfixes,
-  libxext,
-  libxcursor,
-  libx11,
-  xorgproto,
-  libxcb,
-  libglvnd,
-  libepoxy,
-  wayland,
-  freetype,
-  pango,
-  glib,
-  harfbuzz,
-  cairo,
-  gdk-pixbuf,
-  at-spi2-atk,
-  zlib,
-  gtk3,
-  pkg-config,
-  ninja,
-  python312,
-  gitMinimal,
-  version,
-  flutterVersion,
-  dartSdkVersion,
-  swiftshaderHash,
-  swiftshaderRev,
-  hashes,
-  patches,
-  url,
-  runtimeMode ? "release",
-  isOptimized ? runtimeMode != "debug",
-}:
-let
-  constants = callPackage ./constants.nix { platform = stdenv.targetPlatform; };
-
-  python3 = python312;
-
-  src = callPackage ./source.nix {
-    inherit
-      flutterVersion
-      version
-      hashes
-      url
-      ;
-    inherit (stdenv)
-      hostPlatform
-      buildPlatform
-      targetPlatform
-      ;
-  };
-
-  swiftshader = fetchgit {
-    url = "https://swiftshader.googlesource.com/SwiftShader.git";
-    hash = swiftshaderHash;
-    rev = swiftshaderRev;
-
-    postFetch = ''
-      rm --recursive --force $out/third_party/llvm-project
-    '';
-  };
-
-  llvm = symlinkJoin {
-    name = "llvm";
-    paths = [
-      clang
-      llvmPackages.llvm
-    ];
-  };
-
-  outName = "host_${runtimeMode}${lib.optionalString (!isOptimized) "_unopt"}";
-
-  dartPath = "flutter/third_party/dart";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "flutter-engine-${runtimeMode}${lib.optionalString (!isOptimized) "-unopt"}";
-  inherit version src patches;
-
-  setOutputFlags = false;
-  doStrip = isOptimized;
-
-  toolchain = symlinkJoin {
-    name = "flutter-engine-toolchain-${version}";
-
-    paths =
-      lib.flatten (
-        map (dep: lib.optionals (lib.isDerivation dep) ([ dep ] ++ map (output: dep.${output}) dep.outputs))
-          (
-            lib.optionals (stdenv.hostPlatform.isLinux) [
-              gtk3
-              wayland
-              libepoxy
-              libglvnd
-              freetype
-              at-spi2-atk
-              glib
-              gdk-pixbuf
-              harfbuzz
-              pango
-              cairo
-              libxcb
-              libx11
-              libxcursor
-              libxrandr
-              libxrender
-              libxinerama
-              libxi
-              libxext
-              libxfixes
-              libxxf86vm
-              xorgproto
-              zlib
-            ]
-            ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-              clang
-              llvm
-            ]
-          )
-      )
-      ++ [
-        stdenv.cc.libc_dev
-        stdenv.cc.libc_lib
-      ];
-
-    # Needed due to Flutter expecting everything to be relative to $out
-    # and not true absolute path (ie relative to "/").
-    postBuild = ''
-      mkdir --parents $(dirname $(dirname "$out/$out"))
-      ln --symbolic $(dirname "$out") $out/$(dirname "$out")
-    '';
-  };
-
-  NIX_CFLAGS_COMPILE = [
-    "-I${finalAttrs.toolchain}/include"
-    "-O2"
-    "-Wno-error"
-    "-Wno-absolute-value"
-    "-Wno-implicit-float-conversion"
-  ]
-  ++ lib.optional (!isOptimized) "-U_FORTIFY_SOURCE";
-
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    xorg-server
-    openbox
-  ];
-
-  nativeBuildInputs = [
-    (python3.withPackages (
-      ps: with ps; [
-        pyyaml
-      ]
-    ))
-    (tools.vpython python3)
-    gitMinimal
-    pkg-config
-    ninja
-    dart
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ patchelf ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-    darwin.system_cmds
-    darwin.xcode
-    tools.xcode-select
-  ]
-  ++ lib.optionals (stdenv.cc.libc ? bin) [ stdenv.cc.libc.bin ];
-
-  buildInputs = [
-    gtk3
-    libepoxy
-  ]
-  ++ lib.optionals (lib.versionAtLeast flutterVersion "3.41") [
-    at-spi2-atk
-    glib
-  ];
-
-  dontPatch = true;
-
-  env.patchgit = toString [
-    dartPath
-    "flutter"
-    "."
-    "flutter/third_party/skia"
-  ];
-
-  postUnpack =
-    lib.optionalString (lib.versionAtLeast flutterVersion "3.38") ''
-      chmod +w .
-      mkdir --parents bin/internal
-      echo '#!${lib.getExe bash}' > bin/internal/content_aware_hash.sh
-      echo 'echo 1111111111111111111111111111111111111111' >> bin/internal/content_aware_hash.sh
-      chmod +x bin/internal/content_aware_hash.sh
-    ''
-    + ''
-      pushd ${finalAttrs.src.name}
-
-      cp ${
-        fetchurl {
-          url = "https://raw.githubusercontent.com/chromium/chromium/631a813125b886a52274653144019fd1681a0e97/build/config/linux/pkg-config.py";
-          hash = "sha256-9coRpgCewlkFXSGrMVkudaZUll0IFc9jDRBP+2PloOI=";
-        }
-      } src/build/config/linux/pkg-config.py
-
-      cp --preserve=mode,ownership,timestamps --recursive --reflink=auto ${swiftshader} src/flutter/third_party/swiftshader
-      chmod --recursive u+w -- src/flutter/third_party/swiftshader
-
-      ln --symbolic ${llvmPackages.llvm.monorepoSrc} src/flutter/third_party/swiftshader/third_party/llvm-project
-
-      mkdir --parents src/flutter/buildtools/${constants.alt-platform}
-      ln --symbolic ${llvm} src/flutter/buildtools/${constants.alt-platform}/clang
-
-      mkdir --parents src/buildtools/${constants.alt-platform}
-      ln --symbolic ${llvm} src/buildtools/${constants.alt-platform}/clang
-
-      mkdir --parents src/${dartPath}/tools/sdks
-      ln --symbolic ${dart} src/${dartPath}/tools/sdks/dart-sdk
-
-      mkdir --parents src/flutter/third_party/gn/
-      ln --symbolic --force ${lib.getExe gn} src/flutter/third_party/gn/gn
-
-      for dir in ''${patchgit[@]}; do
-        pushd src/$dir
-        rm --recursive --force .git
-        git init
-        git add .
-        git config user.name "nobody"
-        git config user.email "nobody@local.host"
-        git commit --all --message="$dir" --quiet
-        popd
-      done
-
-      dart src/${dartPath}/tools/generate_package_config.dart
-      echo "${dartSdkVersion}" >src/${dartPath}/sdk/version
-      python3 src/flutter/third_party/dart/tools/generate_sdk_version_file.py
-      rm --recursive --force src/third_party/angle/.git
-      python3 src/flutter/tools/pub_get_offline.py
-
-      pushd src/flutter
-
-      for p in ''${patches[@]}; do
-        patch -p1 -i $p
-      done
-
-      popd
-    ''
-    # error: 'close_range' is missing exception specification 'noexcept(true)'
-    + lib.optionalString (lib.versionAtLeast flutterVersion "3.35") ''
-      substituteInPlace src/flutter/third_party/dart/runtime/bin/process_linux.cc \
-        --replace-fail "(unsigned int first, unsigned int last, int flags)" "(unsigned int first, unsigned int last, int flags) noexcept(true)"
-    ''
-    # src/flutter/third_party/libcxx/include/__type_traits/is_referenceable.h:33:1: error: templates must have C++ linkage
-    + lib.optionalString (lib.versionAtLeast flutterVersion "3.41") ''
-      substituteInPlace src/flutter/shell/platform/linux/fl_view_accessible.cc \
-        --replace-fail "// Workaround missing C code compatibility in ATK header." "#include <glib.h>"
-    ''
-    + ''
-      popd
-    '';
-
-  configureFlags = [
-    "--no-prebuilt-dart-sdk"
-    "--embedder-for-target"
-    "--no-goma"
-    "--no-dart-version-git-info"
-  ]
-  ++ lib.optionals (stdenv.targetPlatform.isx86_64 == false) [
-    "--linux"
-    "--linux-cpu ${constants.alt-arch}"
-  ]
-  ++ lib.optional (!isOptimized) "--unoptimized"
-  ++ lib.optional (runtimeMode == "debug") "--no-stripped"
-  ++ lib.optional finalAttrs.finalPackage.doCheck "--enable-unittests"
-  ++ lib.optional (!finalAttrs.finalPackage.doCheck) "--no-enable-unittests";
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export PYTHONPATH=$src/src/build
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export PATH=${darwin.xcode}/Contents/Developer/usr/bin/:$PATH
-  ''
-  + ''
-    python3 ./src/flutter/tools/gn $configureFlags \
-      --runtime-mode ${runtimeMode} \
-      --out-dir $out \
-      --target-sysroot ${finalAttrs.toolchain} \
-      --target-dir ${outName} \
-      --target-triple ${stdenv.targetPlatform.config} \
-      --enable-fontconfig
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    export TERM=dumb
-  ''
-  # ValueError: ZIP does not support timestamps before 1980
-  + ''
-    substituteInPlace src/flutter/build/zip.py \
-      --replace-fail "zipfile.ZipFile(args.output, 'w', zipfile.ZIP_DEFLATED)" "zipfile.ZipFile(args.output, 'w', zipfile.ZIP_DEFLATED, strict_timestamps=False)"
-  ''
-  + ''
-    ninja -C $out/out/${outName} -j$NIX_BUILD_CORES
-
-    runHook postBuild
-  '';
-
-  # Tests are broken
-  doCheck = false;
-  checkPhase = ''
-    runHook preCheck
-
-    ln --symbolic $out/out src/out
-    touch src/out/run_tests.log
-    sh src/flutter/testing/run_tests.sh ${outName}
-    rm src/out/run_tests.log
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    rm --recursive --force $out/out/${outName}/{obj,exe.unstripped,lib.unstripped,zip_archives}
-    rm $out/out/${outName}/{args.gn,build.ninja,build.ninja.d,compile_commands.json,toolchain.ninja}
-    find $out/out/${outName} -name '*_unittests' -delete
-    find $out/out/${outName} -name '*_benchmarks' -delete
-  ''
-  + lib.optionalString (finalAttrs.finalPackage.doCheck) ''
-    rm $out/out/${outName}/{display_list_rendertests,flutter_tester}
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit
-      dartSdkVersion
-      isOptimized
-      runtimeMode
-      outName
-      swiftshader
-      ;
-    dart = callPackage ./dart.nix { engine = finalAttrs.finalPackage; };
-  };
-
-  meta = {
-    # Very broken on Darwin
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Flutter engine";
-    homepage = "https://flutter.dev";
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
-    license = lib.licenses.bsd3;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-  };
-})
diff --git a/pkgs/development/compilers/flutter/engine/source.nix b/pkgs/development/compilers/flutter/engine/source.nix
deleted file mode 100644
index e95828c0b8ab..000000000000
--- a/pkgs/development/compilers/flutter/engine/source.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  callPackage,
-  curlMinimal,
-  pkg-config,
-  gitMinimal,
-  python312,
-  runCommand,
-  writeText,
-  cacert,
-  flutterVersion,
-  version,
-  hashes,
-  url,
-  hostPlatform,
-  targetPlatform,
-  buildPlatform,
-  ...
-}@pkgs:
-let
-  target-constants = callPackage ./constants.nix { platform = targetPlatform; };
-  build-constants = callPackage ./constants.nix { platform = buildPlatform; };
-  tools = pkgs.tools or (callPackage ./tools.nix { inherit hostPlatform buildPlatform; });
-
-  boolOption = value: if value then "True" else "False";
-
-  gclient = writeText "flutter-${version}.gclient" ''
-    solutions = [{
-      "managed": False,
-      "name": ".",
-      "url": "${url}",
-      "custom_vars": {
-        "download_fuchsia_deps": False,
-        "download_android_deps": False,
-        "download_linux_deps": ${boolOption targetPlatform.isLinux},
-        "setup_githooks": False,
-        "download_esbuild": False,
-        "download_dart_sdk": True,
-        "host_cpu": "${build-constants.alt-arch}",
-        "host_os": "${build-constants.alt-os}",
-      },
-    }]
-
-    target_os_only = True
-    target_os = [
-      "${target-constants.alt-os}"
-    ]
-
-    target_cpu_only = True
-    target_cpu = [
-      "${target-constants.alt-arch}"
-    ]
-  '';
-in
-runCommand "flutter-engine-source-${version}-${buildPlatform.system}-${targetPlatform.system}"
-  {
-    pname = "flutter-engine-source";
-    inherit version;
-
-    nativeBuildInputs = [
-      curlMinimal
-      pkg-config
-      gitMinimal
-      tools.cipd
-      (python312.withPackages (
-        ps: with ps; [
-          httplib2
-          six
-        ]
-      ))
-    ];
-
-    env = {
-      NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-      GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-      DEPOT_TOOLS_UPDATE = "0";
-      DEPOT_TOOLS_COLLECT_METRICS = "0";
-      PYTHONDONTWRITEBYTECODE = "1";
-    };
-
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash =
-      (hashes."${buildPlatform.system}" or { })."${targetPlatform.system}"
-        or (throw "Hash not set for ${targetPlatform.system} on ${buildPlatform.system}");
-  }
-  ''
-    source ${../../../../build-support/fetchgit/deterministic-git}
-    export -f clean_git
-    export -f make_deterministic_repo
-
-    mkdir --parents flutter
-    cp ${gclient} flutter/.gclient
-    cd flutter
-    export PATH=$PATH:${tools.depot_tools}
-    python3 ${tools.depot_tools}/gclient.py sync --no-history --shallow --nohooks -j $NIX_BUILD_CORES
-    mv engine $out
-
-    find $out -name '.git' -exec rm --recursive --force {} \; || true
-
-    rm --recursive $out/src/flutter/{buildtools,prebuilts,third_party/swiftshader,third_party/gn/.versions,third_party/dart/tools/sdks/dart-sdk}
-  ''
diff --git a/pkgs/development/compilers/flutter/engine/tools.nix b/pkgs/development/compilers/flutter/engine/tools.nix
index fcc841eaae47..0076fab49667 100644
--- a/pkgs/development/compilers/flutter/engine/tools.nix
+++ b/pkgs/development/compilers/flutter/engine/tools.nix
@@ -2,7 +2,7 @@
   stdenv,
   buildPlatform,
   hostPlatform,
-  callPackage,
+  lib,
   fetchgit,
   fetchurl,
   writeText,
@@ -34,9 +34,66 @@
   },
 }:
 let
-  constants = callPackage ./constants.nix { platform = buildPlatform; };
-  host-constants = callPackage ./constants.nix { platform = hostPlatform; };
-  stdenv-constants = callPackage ./constants.nix { platform = stdenv.hostPlatform; };
+  # Pure function computing the CIPD platform string for a given nixpkgs
+  # platform. Previously lived in ./constants.nix, which was removed together
+  # with the flutterPackages-source mechanism (#546540).
+  mkConstants =
+    platform:
+    let
+      os =
+        if platform.isLinux then
+          "linux"
+        else if platform.isDarwin then
+          "macos"
+        else if platform.isWindows then
+          "windows"
+        else
+          throw "Unsupported OS \"${platform.parsed.kernel.name}\"";
+
+      alt-os = if platform.isDarwin then "mac" else os;
+
+      arch =
+        if platform.isx86_64 then
+          "amd64"
+        else if platform.isx86 && platform.is32bit then
+          "386"
+        else if platform.isAarch64 then
+          "arm64"
+        else if platform.isMips && platform.parsed.cpu.significantByte == "littleEndian" then
+          "mipsle"
+        else if platform.isMips64 then
+          "mips64${lib.optionalString (platform.parsed.cpu.significantByte == "littleEndian") "le"}"
+        else if platform.isPower64 then
+          "ppc64${lib.optionalString (platform.parsed.cpu.significantByte == "littleEndian") "le"}"
+        else if platform.isS390x then
+          "s390x"
+        else if platform.isRiscV64 then
+          "riscv64"
+        else
+          throw "Unsupported CPU \"${platform.parsed.cpu.name}\"";
+
+      alt-arch =
+        if platform.isx86_64 then
+          "x64"
+        else if platform.isAarch64 then
+          "arm64"
+        else
+          platform.parsed.cpu.name;
+    in
+    {
+      inherit
+        os
+        alt-os
+        arch
+        alt-arch
+        ;
+      platform = "${os}-${arch}";
+      alt-platform = "${os}-${alt-arch}";
+    };
+
+  constants = mkConstants buildPlatform;
+  host-constants = mkConstants hostPlatform;
+  stdenv-constants = mkConstants stdenv.hostPlatform;
 in
 {
   depot_tools = fetchgit {
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 4f546902fd30..6011f1523b0f 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -1,16 +1,6 @@
 {
-  useNixpkgsEngine ? false,
   version,
   engineVersion,
-  engineHashes ? { },
-  engineUrl ? "https://github.com/flutter/flutter.git@${engineVersion}",
-  enginePatches ? [ ],
-  engineRuntimeModes ? [
-    "release"
-    "debug"
-  ],
-  engineSwiftShaderHash,
-  engineSwiftShaderRev,
   patches,
   channel,
   dart,
@@ -31,24 +21,7 @@
 }@args:
 
 let
-  engine =
-    if args.useNixpkgsEngine or false then
-      callPackage ./engine/default.nix {
-        inherit (args) dart;
-        dartSdkVersion = args.dart.version;
-        flutterVersion = version;
-        swiftshaderRev = engineSwiftShaderRev;
-        swiftshaderHash = engineSwiftShaderHash;
-        version = engineVersion;
-        hashes = engineHashes;
-        url = engineUrl;
-        patches = enginePatches;
-        runtimeModes = engineRuntimeModes;
-      }
-    else
-      null;
-
-  dart = if args.useNixpkgsEngine or false then engine.dart else args.dart;
+  dart = args.dart;
 
   flutterTools =
     args.flutterTools or (callPackage ./flutter-tools.nix {
@@ -197,15 +170,9 @@ let
       # When other derivations wrap this one, any unmodified files
       # found here should be included as-is, for tooling compatibility.
       sdk = unwrapped;
-    }
-    // lib.optionalAttrs (engine != null) {
-      inherit engine;
     };
 
     meta = {
-      # TODO: investigate why nixpkgs engine fails for versions >= 3.34
-      broken =
-        ((lib.versionOlder version "3.32") || lib.versionAtLeast version "3.34") && useNixpkgsEngine;
       description = "Makes it easy and fast to build beautiful apps for mobile and beyond";
       longDescription = ''
         Flutter is Google's SDK for crafting beautiful,
@@ -213,9 +180,7 @@ let
       '';
       homepage = "https://flutter.dev";
       license = lib.licenses.bsd3;
-      sourceProvenance =
-        with lib.sourceTypes;
-        if useNixpkgsEngine then [ fromSource ] else [ binaryNativeCode ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
diff --git a/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
deleted file mode 100644
index c96a7b9adad2..000000000000
--- a/pkgs/development/compilers/flutter/update/get-engine-hashes.nix.in
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  callPackage,
-  symlinkJoin,
-  lib,
-}:
-let
-  nixpkgsRoot = "@nixpkgs_root@";
-  version = "@flutter_version@";
-  engineVersion = "@engine_version@";
-
-  systemPlatforms = [
-    "x86_64-linux"
-    "aarch64-linux"
-  ];
-
-  derivations = lib.foldl' (
-    acc: buildPlatform:
-    acc
-    ++ (map (
-      targetPlatform:
-      callPackage "${nixpkgsRoot}/pkgs/development/compilers/flutter/engine/source.nix" {
-        targetPlatform = lib.systems.elaborate targetPlatform;
-        hostPlatform = lib.systems.elaborate buildPlatform;
-        buildPlatform = lib.systems.elaborate buildPlatform;
-        flutterVersion = version;
-        version = engineVersion;
-        url = "https://github.com/flutter/flutter.git@${engineVersion}";
-        hashes."${buildPlatform}"."${targetPlatform}" = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
-      }
-    ) systemPlatforms)
-  ) [ ] systemPlatforms;
-in
-symlinkJoin {
-  name = "evaluate-derivations";
-  paths = derivations;
-}
diff --git a/pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in b/pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in
deleted file mode 100644
index aa71f8ae2ad3..000000000000
--- a/pkgs/development/compilers/flutter/update/get-engine-swiftshader.nix.in
+++ /dev/null
@@ -1,10 +0,0 @@
-{ fetchgit }:
-fetchgit {
-  url = "https://swiftshader.googlesource.com/SwiftShader.git";
-  rev = "@engine_swiftshader_rev@";
-
-  # Keep with in sync of pkgs/development/compilers/flutter/engine/package.nix
-  postFetch = ''
-    rm -rf $out/third_party/llvm-project
-  '';
-}
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index 971af0d17285..34e4b2fbf97c 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -16,9 +16,8 @@ import yaml
 FAKE_HASH = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 
 NIXPKGS_ROOT = (
-    subprocess.Popen(
-        ["git", "rev-parse", "--show-toplevel"], stdout=subprocess.PIPE, text=True
-    )
+    subprocess
+    .Popen(["git", "rev-parse", "--show-toplevel"], stdout=subprocess.PIPE, text=True)
     .communicate()[0]
     .strip()
 )
@@ -95,35 +94,6 @@ def nix_build_to_fail(code):
     return stderr
 
 
-def get_engine_hashes(engine_version, flutter_version):
-    code = load_code(
-        "get-engine-hashes.nix",
-        nixpkgs_root=NIXPKGS_ROOT,
-        flutter_version=flutter_version,
-        engine_version=engine_version,
-    )
-
-    stderr = nix_build_to_fail(code)
-
-    pattern = re.compile(
-        rf"/nix/store/.*-flutter-engine-source-{engine_version}-(.+?-.+?)-(.+?-.+?).drv':\n\s+specified: .*\n\s+got:\s+(.+?)\n"
-    )
-    matches = pattern.findall(stderr)
-    result_dict = {}
-
-    for match in matches:
-        flutter_platform, architecture, got = match
-        result_dict.setdefault(flutter_platform, {})[architecture] = got
-
-    def sort_dict_recursive(d):
-        return {
-            k: sort_dict_recursive(v) if isinstance(v, dict) else v
-            for k, v in sorted(d.items())
-        }
-
-    return sort_dict_recursive(result_dict)
-
-
 def get_artifact_hashes(flutter_compact_version):
     code = load_code(
         "get-artifact-hashes.nix",
@@ -210,37 +180,11 @@ def get_pubspec_lock(flutter_compact_version, flutter_src):
     return yaml.safe_load(pubspec_lock_yaml)
 
 
-def get_engine_swiftshader_rev(engine_version):
-    with urllib.request.urlopen(
-        f"https://github.com/flutter/flutter/raw/{engine_version}/DEPS"
-    ) as f:
-        deps = f.read().decode("utf-8")
-        pattern = re.compile(
-            r"Var\('swiftshader_git'\) \+ '\/SwiftShader\.git' \+ '@' \+ \'([0-9a-fA-F]{40})\'\,"
-        )
-        return pattern.findall(deps)[0]
-
-
-def get_engine_swiftshader_hash(engine_swiftshader_rev):
-    code = load_code(
-        "get-engine-swiftshader.nix",
-        engine_swiftshader_rev=engine_swiftshader_rev,
-        hash="",
-    )
-
-    stderr = nix_build_to_fail(code)
-    pattern = re.compile(r"got:\s+(.+?)\n")
-    return pattern.findall(stderr)[0]
-
-
 def write_data(
     nixpkgs_flutter_version_directory,
     flutter_version,
     channel,
     engine_hash,
-    engine_hashes,
-    engine_swiftshader_hash,
-    engine_swiftshader_rev,
     dart_version,
     dart_hash,
     flutter_hash,
@@ -255,10 +199,7 @@ def write_data(
                 {
                     "version": flutter_version,
                     "engineVersion": engine_hash,
-                    "engineSwiftShaderHash": engine_swiftshader_hash,
-                    "engineSwiftShaderRev": engine_swiftshader_rev,
                     "channel": channel,
-                    "engineHashes": engine_hashes,
                     "dartVersion": dart_version,
                     "dartHash": dart_hash,
                     "flutterHash": flutter_hash,
@@ -282,9 +223,6 @@ def update_all_packages():
 
     new_content = [
         "flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });",
-        "flutterPackages-source = recurseIntoAttrs (",
-        "  callPackage ../development/compilers/flutter { useNixpkgsEngine = true; }",
-        ");",
         "flutterPackages = flutterPackages-bin;",
         "flutter = flutterPackages.stable;",
     ] + [
@@ -319,7 +257,7 @@ def update_all_packages():
         file.write("".join(lines))
 
 
-# Finds Flutter version, Dart version, and Engine hash.
+# Finds Flutter version, and Dart version.
 # If the Flutter version is given, it uses that. Otherwise finds the
 # latest stable Flutter version.
 def find_versions(flutter_version=None, channel=None):
@@ -345,7 +283,8 @@ def find_versions(flutter_version=None, channel=None):
         flutter_version = release["version"]
 
     tags = (
-        subprocess.Popen(
+        subprocess
+        .Popen(
             ["git", "ls-remote", "--tags", "https://github.com/flutter/flutter.git"],
             stdout=subprocess.PIPE,
             text=True,
@@ -445,9 +384,6 @@ def main():
     write_data(
         pubspec_lock={},
         artifact_hashes={},
-        engine_hashes={},
-        engine_swiftshader_hash=FAKE_HASH,
-        engine_swiftshader_rev="0",
         **common_data_args,
     )
 
@@ -456,9 +392,6 @@ def main():
     write_data(
         pubspec_lock=pubspec_lock,
         artifact_hashes={},
-        engine_hashes={},
-        engine_swiftshader_hash=FAKE_HASH,
-        engine_swiftshader_rev="0",
         **common_data_args,
     )
 
@@ -467,32 +400,18 @@ def main():
     write_data(
         pubspec_lock=pubspec_lock,
         artifact_hashes=artifact_hashes,
-        engine_hashes={},
-        engine_swiftshader_hash=FAKE_HASH,
-        engine_swiftshader_rev="0",
         **common_data_args,
     )
 
-    engine_hashes = get_engine_hashes(engine_hash, flutter_version)
-
     write_data(
         pubspec_lock=pubspec_lock,
         artifact_hashes=artifact_hashes,
-        engine_hashes=engine_hashes,
-        engine_swiftshader_hash=FAKE_HASH,
-        engine_swiftshader_rev="0",
         **common_data_args,
     )
 
-    engine_swiftshader_rev = get_engine_swiftshader_rev(engine_hash)
-    engine_swiftshader_hash = get_engine_swiftshader_hash(engine_swiftshader_rev)
-
     write_data(
         pubspec_lock=pubspec_lock,
         artifact_hashes=artifact_hashes,
-        engine_hashes=engine_hashes,
-        engine_swiftshader_hash=engine_swiftshader_hash,
-        engine_swiftshader_rev=engine_swiftshader_rev,
         **common_data_args,
     )
 
diff --git a/pkgs/development/compilers/flutter/versions/3_29/data.json b/pkgs/development/compilers/flutter/versions/3_29/data.json
index 4c6757f3bace..2a490d7086ac 100644
--- a/pkgs/development/compilers/flutter/versions/3_29/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_29/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.29.3",
   "engineVersion": "cf56914b326edb0ccb123ffdc60f00060bd513fa",
-  "engineSwiftShaderHash": "sha256-mRLCvhNkmHz7Rv6GzXkY7OB1opBSq+ATWZ466qZdgto=",
-  "engineSwiftShaderRev": "2fa7e9b99ae4e70ea5ae2cc9c8d3afb43391384f",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-3BIBG9z433CDsBqX1T6K2y5kUI5ZTqXBBXLoCrX/f2A=",
-      "x86_64-linux": "sha256-3BIBG9z433CDsBqX1T6K2y5kUI5ZTqXBBXLoCrX/f2A="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-+4CswkW7+0gBcZKrLjugTIG5NWAxCB8y39iUxdND2I4=",
-      "x86_64-linux": "sha256-+4CswkW7+0gBcZKrLjugTIG5NWAxCB8y39iUxdND2I4="
-    }
-  },
   "dartVersion": "3.7.2",
   "dartHash": {
     "x86_64-linux": "sha256-ClgSWEu0+lLcPIlabVvBY197/c/kyio6Zoq3KppbW3Y=",
diff --git a/pkgs/development/compilers/flutter/versions/3_32/data.json b/pkgs/development/compilers/flutter/versions/3_32/data.json
index 53b3a3840ba2..711d79907722 100644
--- a/pkgs/development/compilers/flutter/versions/3_32/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_32/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.32.8",
   "engineVersion": "ef0cd000916d64fa0c5d09cc809fa7ad244a5767",
-  "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
-  "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-JrbIMYwdfe36y6bHj1eAjYOKPGGp7mfWxWDCoCm7wiQ=",
-      "x86_64-linux": "sha256-JrbIMYwdfe36y6bHj1eAjYOKPGGp7mfWxWDCoCm7wiQ="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-R0ut5hzzBgfjbZFB1ofK4jEmr3CcBKHFJUl3c7nmn0E=",
-      "x86_64-linux": "sha256-R0ut5hzzBgfjbZFB1ofK4jEmr3CcBKHFJUl3c7nmn0E="
-    }
-  },
   "dartVersion": "3.8.1",
   "dartHash": {
     "x86_64-linux": "sha256-3eE40VMwrPFD502lIaz+CkD7mBnSI/WqJ3C4DVQ01Z4=",
diff --git a/pkgs/development/compilers/flutter/versions/3_35/data.json b/pkgs/development/compilers/flutter/versions/3_35/data.json
index 8fb3d6bbd85e..5ae15afa580b 100644
--- a/pkgs/development/compilers/flutter/versions/3_35/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_35/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.35.7",
   "engineVersion": "035316565ad77281a75305515e4682e6c4c6f7ca",
-  "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
-  "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-v2L0MQRTXvWngb8fu/AR9iofq2CDq1HFedXE8cSzOws=",
-      "x86_64-linux": "sha256-v2L0MQRTXvWngb8fu/AR9iofq2CDq1HFedXE8cSzOws="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-RKfKhFwlwVEguWqI6OinTqdCM3yNTP/5PwevREmS4Nk=",
-      "x86_64-linux": "sha256-RKfKhFwlwVEguWqI6OinTqdCM3yNTP/5PwevREmS4Nk="
-    }
-  },
   "dartVersion": "3.9.2",
   "dartHash": {
     "x86_64-linux": "sha256-ZJcii2WBCE4PNt5+S2nH4hj+WoZuhRLFkzMlSZEa01Y=",
diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
index 0561fac74b8b..f324eb631f91 100644
--- a/pkgs/development/compilers/flutter/versions/3_38/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_38/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.38.10",
   "engineVersion": "cafcda5721a78a7884db92f13c5e89f7643d52dd",
-  "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
-  "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-qhOj6VT1aKhBApEr5R10NwalozUPMQKuUXfhcscTDTs=",
-      "x86_64-linux": "sha256-qhOj6VT1aKhBApEr5R10NwalozUPMQKuUXfhcscTDTs="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-VriQI7YmeM/HrZvLPRllxn5D/0r5xJiCzsn4XeBXO+A=",
-      "x86_64-linux": "sha256-VriQI7YmeM/HrZvLPRllxn5D/0r5xJiCzsn4XeBXO+A="
-    }
-  },
   "dartVersion": "3.10.9",
   "dartHash": {
     "x86_64-linux": "sha256-Js8cesRAseVfa5CCQSmnJJVBYl+S7Zy7ax/vNbWMjQ0=",
diff --git a/pkgs/development/compilers/flutter/versions/3_41/data.json b/pkgs/development/compilers/flutter/versions/3_41/data.json
index 8bc39d31b938..94852c605734 100644
--- a/pkgs/development/compilers/flutter/versions/3_41/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_41/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.41.9",
   "engineVersion": "42d3d75a56efe1a2e9902f52dc8006099c45d937",
-  "engineSwiftShaderHash": "sha256-qbtCl2nTpmtp9dnaoXc7rF3RqLnAZEmzw1BzPoCRWrc=",
-  "engineSwiftShaderRev": "794b0cfce1d828d187637e6d932bae484fbe0976",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-2nXNMgSXP2bwYUrHxofN1uu8ZnIPSVewR7Lg50BIW0E=",
-      "x86_64-linux": "sha256-2nXNMgSXP2bwYUrHxofN1uu8ZnIPSVewR7Lg50BIW0E="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-Tu0gC4wxbV8sGU46bODhQETlVs3D8fI4ziuL26Gt8Fw=",
-      "x86_64-linux": "sha256-Tu0gC4wxbV8sGU46bODhQETlVs3D8fI4ziuL26Gt8Fw="
-    }
-  },
   "dartVersion": "3.11.5",
   "dartHash": {
     "x86_64-linux": "sha256-V/OrWsJIgwYLH/ErzaxHLtdlY+xzZOiPim1B5PDbB18=",
diff --git a/pkgs/development/compilers/flutter/versions/3_44/data.json b/pkgs/development/compilers/flutter/versions/3_44/data.json
index a8de805e4bb6..d32f78d79a9f 100644
--- a/pkgs/development/compilers/flutter/versions/3_44/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_44/data.json
@@ -1,19 +1,7 @@
 {
   "version": "3.44.4",
   "engineVersion": "a10d8ac38de835021c8d2f920dbf50a920ccc030",
-  "engineSwiftShaderHash": "sha256-qbtCl2nTpmtp9dnaoXc7rF3RqLnAZEmzw1BzPoCRWrc=",
-  "engineSwiftShaderRev": "794b0cfce1d828d187637e6d932bae484fbe0976",
   "channel": "stable",
-  "engineHashes": {
-    "aarch64-linux": {
-      "aarch64-linux": "sha256-R9xvuvdeoHLX4K52S7lAQW8iA7DIuIMjjntk1RcMVR8=",
-      "x86_64-linux": "sha256-R9xvuvdeoHLX4K52S7lAQW8iA7DIuIMjjntk1RcMVR8="
-    },
-    "x86_64-linux": {
-      "aarch64-linux": "sha256-zEbGTWZbsRG91YgHsyDU3wbXCLM0nk5TdbOAyjq1uMM=",
-      "x86_64-linux": "sha256-zEbGTWZbsRG91YgHsyDU3wbXCLM0nk5TdbOAyjq1uMM="
-    }
-  },
   "dartVersion": "3.12.2",
   "dartHash": {
     "x86_64-linux": "sha256-KOR7RM8HXzZ3EEbAaLsNF0IBz5x2CHRK7RzCMgQpnC0=",
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 250c79afb0c4..60cc0234d881 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -8,7 +8,7 @@
     "universal"
     "web"
   ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && !(flutter ? engine)) "linux"
+  ++ lib.optional stdenv.hostPlatform.isLinux "linux"
   ++ lib.optional (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isDarwin) "android"
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "macos"
@@ -190,12 +190,6 @@ in
       mkdir --parents $out/bin
       makeWrapper '${immutableFlutter}' $out/bin/flutter \
         --set-default ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
-    ''
-    + lib.optionalString (flutter ? engine && flutter.engine.meta.available) ''
-      --set-default FLUTTER_ENGINE "${flutter.engine}" \
-      --add-flags "--local-engine-host ${flutter.engine.outName}" \
-    ''
-    + ''
         --suffix PATH : '${lib.makeBinPath (tools ++ buildTools)}' \
         --suffix PKG_CONFIG_PATH : "$FLUTTER_PKG_CONFIG_PATH" \
         --suffix LIBRARY_PATH : '${lib.makeLibraryPath appStaticBuildDeps}' \
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dfb77664dd7b..f60814ba46c4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -842,6 +842,7 @@ mapAliases {
   flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
   flutter327 = throw "flutter327 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
+  flutterPackages-source = throw "'flutterPackages-source' is unmaintained and has been removed"; # Added 2026-07-28
   fmsynth = throw "'fmsynth' has been removed as it was broken and unmaintained both upstream and in nixpkgs."; # Added 2025-09-01
   follow = warnAlias "follow has been renamed to folo" folo; # Added 2025-05-18
   fondo = throw "'fondo' has been removed as it was unmaintained upstream and depended on libsoup 2.4"; # Added 2026-06-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ac66eeeef66..bfe6b29dbb1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3217,9 +3217,6 @@ with pkgs;
   filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
-  flutterPackages-source = recurseIntoAttrs (
-    callPackage ../development/compilers/flutter { useNixpkgsEngine = true; }
-  );
   flutterPackages = flutterPackages-bin;
   flutter = flutterPackages.stable;
   flutter344 = flutterPackages.v3_44;
