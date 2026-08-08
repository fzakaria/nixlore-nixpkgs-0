From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace misuses of lib.optional{,s} with lib.optionalString
Date: Sat, 08 Aug 2026 00:01:27 +0000
Message-ID: <550348.patch.7f546b4208bd@nixpkgs.nixlore.dev>
In-Reply-To: <550348@nixpkgs.nixlore.dev>
References: <550348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550348/commits/7f546b4208bd576c24a4922bd25198bafbc1bdd0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/centerpiece/package.nix       |  2 +-
 pkgs/by-name/ch/chipsec/package.nix           |  2 +-
 pkgs/by-name/co/corepack/package.nix          |  2 +-
 pkgs/by-name/cs/csound/package.nix            |  2 +-
 pkgs/by-name/da/dash/package.nix              |  2 +-
 pkgs/by-name/da/dashy-ui/package.nix          |  2 +-
 pkgs/by-name/di/direwolf/package.nix          |  2 +-
 pkgs/by-name/do/dovi-tool/package.nix         |  2 +-
 pkgs/by-name/dr/draco/package.nix             |  2 +-
 pkgs/by-name/es/esdm/package.nix              |  2 +-
 pkgs/by-name/gg/gg-jj/package.nix             |  2 +-
 pkgs/by-name/he/heimdall/package.nix          |  2 +-
 pkgs/by-name/ht/htslib/package.nix            |  4 +-
 pkgs/by-name/kc/kcollectd/package.nix         |  2 +-
 pkgs/by-name/li/libsbml/package.nix           |  2 +-
 pkgs/by-name/li/lightgbm/package.nix          |  4 +-
 pkgs/by-name/mc/mcrl2/package.nix             |  4 +-
 pkgs/by-name/ms/mstflint/package.nix          | 44 +++++++++----------
 pkgs/by-name/na/nanoboyadvance/package.nix    |  2 +-
 pkgs/by-name/nf/nfd/package.nix               |  2 +-
 pkgs/by-name/op/opencpn/package.nix           |  2 +-
 pkgs/by-name/op/ophcrack/package.nix          |  2 +-
 .../prometheus-postfix-exporter/package.nix   |  2 +-
 pkgs/by-name/rm/rmfakecloud/package.nix       |  4 +-
 pkgs/by-name/sa/samtools/package.nix          |  2 +-
 pkgs/by-name/sn/snowcrash/package.nix         |  2 +-
 pkgs/by-name/sq/sqlitebrowser/package.nix     |  2 +-
 pkgs/by-name/st/stirling-pdf/package.nix      |  2 +-
 pkgs/by-name/sw/swayrbar/package.nix          |  2 +-
 pkgs/by-name/te/temporal_capi/package.nix     |  2 +-
 pkgs/by-name/wa/waybar/package.nix            |  2 +-
 pkgs/by-name/wi/wivrn/package.nix             |  2 +-
 pkgs/by-name/xg/xgboost/package.nix           |  2 +-
 pkgs/desktops/lxqt/libfm-qt/default.nix       |  2 +-
 pkgs/desktops/lxqt/libqtxdg/default.nix       |  2 +-
 pkgs/desktops/lxqt/qtermwidget/default.nix    |  2 +-
 pkgs/development/libraries/itk/generic.nix    |  2 +-
 .../libraries/maplibre-native-qt/default.nix  |  2 +-
 .../ocaml-modules/bigstring/default.nix       |  2 +-
 .../python-modules/bloodyad/default.nix       |  2 +-
 .../python-modules/torchaudio/bin.nix         |  2 +-
 .../rocm-modules/rocmlir/default.nix          |  2 +-
 pkgs/servers/web-apps/lemmy/server.nix        |  2 +-
 43 files changed, 67 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
index 11dd38e8e9a5..bd4772afa3a4 100644
--- a/pkgs/by-name/ce/centerpiece/package.nix
+++ b/pkgs/by-name/ce/centerpiece/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxrandr
   ];
 
-  postFixup = lib.optional stdenv.hostPlatform.isLinux ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     rpath=$(patchelf --print-rpath $out/bin/centerpiece)
     patchelf --set-rpath "$rpath:${
       lib.makeLibraryPath [
diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
index fbfbdfbf1a6f..905d5208d363 100644
--- a/pkgs/by-name/ch/chipsec/package.nix
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -43,7 +43,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   # Marker file preventing driver from being built
-  preBuild = lib.optionals (!withDriver) ''
+  preBuild = lib.optionalString (!withDriver) ''
     touch README.NO_KERNEL_DRIVER
   '';
 
diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index 721dd6134500..64d3d6e4ca39 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -88,7 +88,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
   # Built-in SQLite support is only available in Node.js 22+, and required to run the tests.
-  preInstallCheck = lib.optional (lib.versionAtLeast nodejs.version "22") ''
+  preInstallCheck = lib.optionalString (lib.versionAtLeast nodejs.version "22") ''
     # Exclude test files that require internet access.
     NOCK_ENV=replay yarn test --reporter tap --exclude tests/config.test.ts --exclude tests/Use.test.ts
   '';
diff --git a/pkgs/by-name/cs/csound/package.nix b/pkgs/by-name/cs/csound/package.nix
index 49d990b2a6e8..8b92c2403782 100644
--- a/pkgs/by-name/cs/csound/package.nix
+++ b/pkgs/by-name/cs/csound/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Library/Frameworks
     ln -s $out/lib/CsoundLib64.framework $out/Library/Frameworks
   '';
diff --git a/pkgs/by-name/da/dash/package.nix b/pkgs/by-name/da/dash/package.nix
index 3e4a5241711a..1b1e6ceeef9d 100644
--- a/pkgs/by-name/da/dash/package.nix
+++ b/pkgs/by-name/da/dash/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "strictflexarrays3" ];
 
   configureFlags = [ "--with-libedit" ];
-  preConfigure = lib.optional stdenv.hostPlatform.isStatic ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isStatic ''
     export LIBS="$(''${PKG_CONFIG:-pkg-config} --libs --static libedit)"
   '';
 
diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index abf2fa0b6056..b18f82c0f514 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   # the way the client parses things
   # - Instead, we use `remarshal` to convert it to yaml
   # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
-  preBuild = lib.optional (settings != { }) ''
+  preBuild = lib.optionalString (settings != { }) ''
     echo "Writing settings override..."
     json2yaml '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml
     yarn validate-config --offline
diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
index 9be36e7f3b19..02ec050a7712 100644
--- a/pkgs/by-name/di/direwolf/package.nix
+++ b/pkgs/by-name/di/direwolf/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  preConfigure = lib.optionals (!extraScripts) ''
+  preConfigure = lib.optionalString (!extraScripts) ''
     echo "" > scripts/CMakeLists.txt
   '';
 
diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
index 94bfcb8c59c5..5c611438cf69 100644
--- a/pkgs/by-name/do/dovi-tool/package.nix
+++ b/pkgs/by-name/do/dovi-tool/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
   ];
 
-  preCheck = lib.optionals (!stdenv.hostPlatform.isDarwin) ''
+  preCheck = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # Fontconfig error: Cannot load default config file: No such file: (null)
     export FONTCONFIG_FILE="${fontsConf}"
     # Fontconfig error: No writable cache directories
diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
index 796b3a3f20e8..ddc69322b098 100644
--- a/pkgs/by-name/dr/draco/package.nix
+++ b/pkgs/by-name/dr/draco/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # ld: unknown option: --start-group
-  postPatch = lib.optional stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/draco_targets.cmake \
       --replace-fail "^Clang" "^AppleClang"
   '';
diff --git a/pkgs/by-name/es/esdm/package.nix b/pkgs/by-name/es/esdm/package.nix
index 57f1b2e2749e..1aa9271c98b5 100644
--- a/pkgs/by-name/es/esdm/package.nix
+++ b/pkgs/by-name/es/esdm/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "drng_max_reseed_bits" (toString drngMaxReseedBits))
   ];
 
-  postFixup = lib.optionals fips140 ''
+  postFixup = lib.optionalString fips140 ''
     $out/bin/esdm-tool --fips-checkfile $out/bin/.esdm-server.hmac \
                        --fips-targetfile $out/bin/esdm-server
   '';
diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
index 4d1a93bce638..4a7250cd11ff 100644
--- a/pkgs/by-name/gg/gg-jj/package.nix
+++ b/pkgs/by-name/gg/gg-jj/package.nix
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.OPENSSL_NO_VENDOR = true;
 
-  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/bin
     ln -s $out/Applications/gg.app/Contents/MacOS/gg $out/bin/gg
   '';
diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
index 3f62a708927f..4bf38ace9944 100644
--- a/pkgs/by-name/he/heimdall/package.nix
+++ b/pkgs/by-name/he/heimdall/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   # heimdall cli looked up from PATH by gui
-  preFixup = lib.optional enableGUI ''
+  preFixup = lib.optionalString enableGUI ''
     qtWrapperArgs+=(--prefix PATH : "$out/bin")
   '';
 
diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index fdb42b4f3c14..6ae98233d988 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -48,12 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
       ];
 
   # In the case of static builds, we need to replace the build and install phases
-  buildPhase = lib.optional stdenv.hostPlatform.isStatic ''
+  buildPhase = lib.optionalString stdenv.hostPlatform.isStatic ''
     make AR=$AR lib-static
     make LDFLAGS=-static bgzip htsfile tabix
   '';
 
-  installPhase = lib.optional stdenv.hostPlatform.isStatic ''
+  installPhase = lib.optionalString stdenv.hostPlatform.isStatic ''
     install -d $out/bin
     install -d $out/lib
     install -d $out/include/htslib
diff --git a/pkgs/by-name/kc/kcollectd/package.nix b/pkgs/by-name/kc/kcollectd/package.nix
index da386c80c712..876f20b810ae 100644
--- a/pkgs/by-name/kc/kcollectd/package.nix
+++ b/pkgs/by-name/kc/kcollectd/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-35zb5Kx0tRP5l0hILdomCu2YSQfng02mbyyAClm4uZs=";
   };
 
-  postPatch = lib.optional (!lib.versionOlder rrdtool.version "1.9.0") ''
+  postPatch = lib.optionalString (!lib.versionOlder rrdtool.version "1.9.0") ''
     substituteInPlace kcollectd/rrd_interface.cc --replace-fail 'char *arg[] =' 'const char *arg[] ='
   '';
 
diff --git a/pkgs/by-name/li/libsbml/package.nix b/pkgs/by-name/li/libsbml/package.nix
index 9f491de86d62..d7209c4d136e 100644
--- a/pkgs/by-name/li/libsbml/package.nix
+++ b/pkgs/by-name/li/libsbml/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withPython "-DWITH_PYTHON=ON";
 
-  postInstall = lib.optional withPython ''
+  postInstall = lib.optionalString withPython ''
     mv $out/${python.sitePackages}/libsbml/libsbml.py $out/${python.sitePackages}/libsbml/__init__.py
   '';
 
diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
index 4573747649a1..674ac37cd563 100644
--- a/pkgs/by-name/li/lightgbm/package.nix
+++ b/pkgs/by-name/li/lightgbm/package.nix
@@ -152,13 +152,13 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "__BUILD_FOR_PYTHON" true)
     ];
 
-  configurePhase = lib.optionals rLibrary ''
+  configurePhase = lib.optionalString rLibrary ''
     export R_LIBS_SITE="$out/library:$R_LIBS_SITE''${R_LIBS_SITE:+:}"
   '';
 
   # set the R package buildPhase to null because lightgbm has a
   # custom builder script that builds and installs in one step
-  buildPhase = lib.optionals rLibrary "";
+  buildPhase = lib.optionalString rLibrary "";
 
   inherit doCheck;
 
diff --git a/pkgs/by-name/mc/mcrl2/package.nix b/pkgs/by-name/mc/mcrl2/package.nix
index b849cbe89097..1d86148ae72a 100644
--- a/pkgs/by-name/mc/mcrl2/package.nix
+++ b/pkgs/by-name/mc/mcrl2/package.nix
@@ -21,14 +21,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ur7GGXbYvVmrEUq/CTRyuVNLDHKfFrYHJibo0JvYhyM=";
   };
 
-  postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/mCRL2.app $out/Applications
     mkdir $out/bin
     makeWrapper "$out/Applications/mCRL2.app/Contents/MacOS/mCRL2" "$out/bin/mcrl2ide"
   '';
 
-  postFixup = lib.optional stdenv.hostPlatform.isDarwin ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     APP_DIR="$out/Applications/mCRL2.app/Contents"
     find "$APP_DIR/lib" -name "*.dylib" | while read lib; do
       install_name_tool -id "@rpath/$(basename "$lib")" "$lib" || true
diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 146e64cd6761..fb48051c92d5 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -76,29 +76,27 @@ stdenv.mkDerivation (finalAttrs: {
   #
   # Remove patch for regex check, after https://github.com/Mellanox/mstflint/pull/871
   # got merged.
-  prePatch = [
-    ''
-      patchShebangs eval_git_sha.sh
-      substituteInPlace configure.ac \
-          --replace "build_cpu" "host_cpu"
-      substituteInPlace common/compatibility.h \
-          --replace "#define ROOT_PATH \"/\"" "#define ROOT_PATH \"$out/\""
-      substituteInPlace configure.ac \
-          --replace 'Whether to use GNU C regex])' 'Whether to use GNU C regex])],[AC_MSG_RESULT([yes])'
-    ''
-    (lib.optionals (!onlyFirmwareUpdater) ''
-      substituteInPlace common/python_wrapper.sh \
-        --replace \
-        'exec $PYTHON_EXEC $SCRIPT_PATH "$@"' \
-        'export PATH=$PATH:${
-          lib.makeBinPath [
-            (placeholder "out")
-            pciutils
-            busybox
-          ]
-        }; exec ${python3}/bin/python3 $SCRIPT_PATH "$@"'
-    '')
-  ];
+  prePatch = ''
+    patchShebangs eval_git_sha.sh
+    substituteInPlace configure.ac \
+        --replace "build_cpu" "host_cpu"
+    substituteInPlace common/compatibility.h \
+        --replace "#define ROOT_PATH \"/\"" "#define ROOT_PATH \"$out/\""
+    substituteInPlace configure.ac \
+        --replace 'Whether to use GNU C regex])' 'Whether to use GNU C regex])],[AC_MSG_RESULT([yes])'
+  ''
+  + lib.optionalString (!onlyFirmwareUpdater) ''
+    substituteInPlace common/python_wrapper.sh \
+      --replace \
+      'exec $PYTHON_EXEC $SCRIPT_PATH "$@"' \
+      'export PATH=$PATH:${
+        lib.makeBinPath [
+          (placeholder "out")
+          pciutils
+          busybox
+        ]
+      }; exec ${python3}/bin/python3 $SCRIPT_PATH "$@"'
+  '';
 
   configureFlags = [
     "--enable-xml2"
diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index dc23f2c877ff..23d62ac6f6a6 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Make it runnable from the terminal on Darwin
-  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir "$out/bin"
     ln -s "$out/Applications/NanoBoyAdvance.app/Contents/MacOS/NanoBoyAdvance" "$out/bin/NanoBoyAdvance"
   '';
diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
index 964f1ed11a66..3cff12caab7d 100644
--- a/pkgs/by-name/nf/nfd/package.nix
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
   };
 
-  prePatch = lib.optional withWebSocket ''
+  prePatch = lib.optionalString withWebSocket ''
     ln -s ${websocketpp}/include/websocketpp websocketpp
   '';
 
diff --git a/pkgs/by-name/op/opencpn/package.nix b/pkgs/by-name/op/opencpn/package.nix
index 7a24815f0e6e..01ef58696d84 100644
--- a/pkgs/by-name/op/opencpn/package.nix
+++ b/pkgs/by-name/op/opencpn/package.nix
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
     mv $out/bin/OpenCPN.app $out/Applications
     makeWrapper $out/Applications/OpenCPN.app/Contents/MacOS/OpenCPN $out/bin/opencpn
diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
index fd67f0d24f03..d24e606734db 100644
--- a/pkgs/by-name/op/ophcrack/package.nix
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       [ "--disable-gui" ]
   );
 
-  installPhase = lib.optional (stdenv.hostPlatform.isDarwin && enableGui) ''
+  installPhase = lib.optionalString (stdenv.hostPlatform.isDarwin && enableGui) ''
     mkdir -p $out/Applications
     cp -R src/ophcrack.app $out/Applications/ophcrack.app
   '';
diff --git a/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
index 4495b8c30878..ae34195db3ad 100644
--- a/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
   buildInputs = lib.optionals withSystemdSupport [ systemdLibs ];
   tags = lib.optionals (!withSystemdSupport) "nosystemd";
 
-  postInstall = lib.optionals withSystemdSupport ''
+  postInstall = lib.optionalString withSystemdSupport ''
     wrapProgram $out/bin/postfix_exporter \
       --prefix LD_LIBRARY_PATH : "${lib.getLib systemdLibs}/lib"
   '';
diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
index 5f56e56f255b..f62891b6639c 100644
--- a/pkgs/by-name/rm/rmfakecloud/package.nix
+++ b/pkgs/by-name/rm/rmfakecloud/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
     fetcherVersion = 4;
     hash = "sha256-UQT6uYusDw7Hd+1URrSQkyorajih6oF0LSMpPZy9K1w=";
   };
-  preBuild = lib.optionals enableWebui ''
+  preBuild = lib.optionalString enableWebui ''
     # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart
     rm -r ui/node_modules/sass-embedded ui/node_modules/.pnpm/sass-embedded*
 
@@ -53,7 +53,7 @@ buildGoModule rec {
   ];
 
   # ... or don't embed it in the server
-  postPatch = lib.optionals (!enableWebui) ''
+  postPatch = lib.optionalString (!enableWebui) ''
     sed -i '/go:/d' ui/assets.go
   '';
 
diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
index 46581e2e655f..8917ccf4b489 100644
--- a/pkgs/by-name/sa/samtools/package.nix
+++ b/pkgs/by-name/sa/samtools/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     htslib
   ];
 
-  preConfigure = lib.optional stdenv.hostPlatform.isStatic ''
+  preConfigure = lib.optionalString stdenv.hostPlatform.isStatic ''
     export LIBS="-lz -lbz2 -llzma"
   '';
   makeFlags = lib.optional stdenv.hostPlatform.isStatic "AR=${stdenv.cc.targetPrefix}ar";
diff --git a/pkgs/by-name/sn/snowcrash/package.nix b/pkgs/by-name/sn/snowcrash/package.nix
index 16f353d862a5..2009396fec73 100644
--- a/pkgs/by-name/sn/snowcrash/package.nix
+++ b/pkgs/by-name/sn/snowcrash/package.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  postFixup = lib.optionals (!stdenv.hostPlatform.isDarwin) ''
+  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mv $out/bin/SNOWCRASH $out/bin/${pname}
   '';
 
diff --git a/pkgs/by-name/sq/sqlitebrowser/package.nix b/pkgs/by-name/sq/sqlitebrowser/package.nix
index 8cf6b67850d2..042b1a0262a4 100644
--- a/pkgs/by-name/sq/sqlitebrowser/package.nix
+++ b/pkgs/by-name/sq/sqlitebrowser/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "QSCINTILLA_INCLUDE_DIR" "${lib.getDev qt'.qscintilla}/include")
   ];
 
-  postInstall = lib.optional stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Copy the icon file to the app bundle
     target="$(find . -name "*.app")"
     mkdir -p "$target/Contents/Resources/"
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 829d6726ef7b..6712a39e979a 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseGradleBuild = isDesktopVariant; # we'll use the buildPhase from cargo-tauri-hook for the desktop app
 
   # prepare the resources before building the desktop app
-  preBuild = lib.optionals isDesktopVariant ''
+  preBuild = lib.optionalString isDesktopVariant ''
     MODE=desktop task frontend:prepare
 
     # this simulates what the desktop:jlink:jar would do
diff --git a/pkgs/by-name/sw/swayrbar/package.nix b/pkgs/by-name/sw/swayrbar/package.nix
index e088ab55f8f1..20e86ec27e91 100644
--- a/pkgs/by-name/sw/swayrbar/package.nix
+++ b/pkgs/by-name/sw/swayrbar/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export HOME=$TMPDIR
   '';
 
-  postInstall = lib.optionals withPulseaudio ''
+  postInstall = lib.optionalString withPulseaudio ''
     wrapProgram "$out/bin/swayrbar" \
       --prefix PATH : "$out/bin:${lib.makeBinPath [ pulseaudio ]}"
   '';
diff --git a/pkgs/by-name/te/temporal_capi/package.nix b/pkgs/by-name/te/temporal_capi/package.nix
index faa46d23f8d8..a5a7fc7a7d2d 100644
--- a/pkgs/by-name/te/temporal_capi/package.nix
+++ b/pkgs/by-name/te/temporal_capi/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     Cflags: -I\''${includedir}
     EOF
   '';
-  postFixup = lib.optional (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic) ''
+  postFixup = lib.optionalString (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic) ''
     ${stdenv.cc.targetPrefix}install_name_tool -id "$out/lib/libtemporal_capi.dylib" "$out/lib/libtemporal_capi.dylib"
   '';
 
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index d7a442baef82..c7f454a67efc 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-49ZKgK96a9uFip+svOdnw397xcEjiftXzd9gyv1H3sU=";
   };
 
-  postUnpack = lib.optional cavaSupport ''
+  postUnpack = lib.optionalString cavaSupport ''
     pushd "$sourceRoot"
     cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-${libcava.version}
     patchShebangs .
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 6f6171c1834b..e0cb0f17e2f0 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  preFixup = lib.optional (!clientLibOnly) ''
+  preFixup = lib.optionalString (!clientLibOnly) ''
     wrapProgram "$out/bin/wivrn-server" \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index cff46786a729..31025120a5c9 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -90,7 +90,7 @@ effectiveStdenv.mkDerivation rec {
     ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
     ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
 
-  preConfigure = lib.optionals rLibrary ''
+  preConfigure = lib.optionalString rLibrary ''
     substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
     export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
   '';
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index e1f25909741b..bdc5968a40cb 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater { };
 
-  postPatch = lib.optionals (version == "1.4.0") ''
+  postPatch = lib.optionalString (version == "1.4.0") ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 44d074a8e011..56cfbdaf9a45 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  postPatch = lib.optionals (version == "3.12.0") ''
+  postPatch = lib.optionalString (version == "3.12.0") ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
diff --git a/pkgs/desktops/lxqt/qtermwidget/default.nix b/pkgs/desktops/lxqt/qtermwidget/default.nix
index efad2ed3a5bf..b09170f30dda 100644
--- a/pkgs/desktops/lxqt/qtermwidget/default.nix
+++ b/pkgs/desktops/lxqt/qtermwidget/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
-  postPatch = lib.optionals (version == "1.4.0") ''
+  postPatch = lib.optionalString (version == "1.4.0") ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 3.1.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index adfb5719c876..b053eeee5828 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -189,7 +189,7 @@ stdenv.mkDerivation {
 
   # remove forbidden reference to /build which occur when building the Python wrapping
   # (also remove a copy of itkTestDriver with incorrect permissions/RPATH):
-  preFixup = lib.optionals enablePython ''
+  preFixup = lib.optionalString enablePython ''
     rm $out/${python.sitePackages}/itk/itkTestDriver
     find $out/${python.sitePackages}/itk -type f -name '*.so*' -exec \
       patchelf {} --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" \;
diff --git a/pkgs/development/libraries/maplibre-native-qt/default.nix b/pkgs/development/libraries/maplibre-native-qt/default.nix
index 76f30c3acc21..59c5eb12e71d 100644
--- a/pkgs/development/libraries/maplibre-native-qt/default.nix
+++ b/pkgs/development/libraries/maplibre-native-qt/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = lib.optionals (lib.versionAtLeast qtlocation.version "6.10") ''
+  postPatch = lib.optionalString (lib.versionAtLeast qtlocation.version "6.10") ''
     # fix build with Qt 6.10
     # included in https://github.com/maplibre/maplibre-native-qt/pull/216
     substituteInPlace CMakeLists.txt \
diff --git a/pkgs/development/ocaml-modules/bigstring/default.nix b/pkgs/development/ocaml-modules/bigstring/default.nix
index 1c19f98ae683..106e2b2cd8d4 100644
--- a/pkgs/development/ocaml-modules/bigstring/default.nix
+++ b/pkgs/development/ocaml-modules/bigstring/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
   minimalOCamlVersion = "4.03";
 
   # Ensure compatibility with OCaml ≥ 5.0
-  preConfigure = lib.optional (lib.versionAtLeast ocaml.version "4.08") ''
+  preConfigure = lib.optionalString (lib.versionAtLeast ocaml.version "4.08") ''
     substituteInPlace src/dune --replace '(libraries bytes bigarray)' ""
   '';
 
diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 2232b5013bcf..38dd911ef684 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   # but this causes a FileAlreadyExists error during installation
   # on Darwin (case-insensitive filesystem).
   # https://github.com/CravateRouge/bloodyAD/issues/99
-  postPatch = lib.optionals stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace pyproject.toml \
       --replace-fail "bloodyAD = \"bloodyAD.main:main\"" ""
   '';
diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
index b990bcbb747f..3d6cd7c08ff7 100644
--- a/pkgs/development/python-modules/torchaudio/bin.nix
+++ b/pkgs/development/python-modules/torchaudio/bin.nix
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ torch-bin ];
 
-  preInstall = lib.optionals stdenv.hostPlatform.isLinux ''
+  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     addAutoPatchelfSearchPath "${torch-bin}/${python.sitePackages}/torch"
   '';
 
diff --git a/pkgs/development/rocm-modules/rocmlir/default.nix b/pkgs/development/rocm-modules/rocmlir/default.nix
index ef039a40d8e1..e1986d19507d 100644
--- a/pkgs/development/rocm-modules/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/rocmlir/default.nix
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
         stdenv.cc.cc
       ];
     in
-    lib.optionals (!buildRockCompiler) ''
+    lib.optionalString (!buildRockCompiler) ''
       mkdir -p $external/lib
       cp -a external/llvm-project/llvm/lib/{*.a*,*.so*} $external/lib
       patchelf --set-rpath $external/lib:$out/lib:${libPath} $external/lib/*.so*
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index 1b6028b4f37e..95d574c55afa 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage rec {
 
   # This gets installed automatically by cargoInstallHook,
   # but we don't actually need it, and it leaks a reference to rustc.
-  postInstall = lib.optionals (!stdenv.hostPlatform.isDarwin) ''
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     rm $out/lib/libhtml2md.so
   '';
 
