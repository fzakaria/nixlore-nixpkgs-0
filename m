From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] muon: add setup hook
Date: Sat, 27 Sep 2025 13:06:23 +0000
Message-ID: <446638.patch.ae86918a47e7@nixpkgs.nixlore.dev>
In-Reply-To: <446638@nixpkgs.nixlore.dev>
References: <446638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446638/commits/ae86918a47e7e34c3ca6440b30ef14a77e8704c5
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/package.nix   |   8 +-
 pkgs/by-name/mu/muon/setup-hook.sh | 162 +++++++++++++++++++++++++++++
 2 files changed, 168 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mu/muon/setup-hook.sh

diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index 2e3bf83b0682..82843883db7a 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libpkgconf,
   pkgconf,
+  replaceVars,
   samurai,
   zlib,
   embedSamurai ? false,
@@ -169,6 +170,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  setupHook = replaceVars ./setup-hook.sh {
+    embedSamurai = lib.boolToString embedSamurai;
+    isFreeBSD = lib.boolToString stdenv.hostPlatform.isFreeBSD;
+  };
+
   passthru.srcsAttrs = {
     muon-src = fetchFromSourcehut {
       name = "muon-src";
@@ -214,5 +220,3 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "muon";
   };
 })
-# TODO LIST:
-# 1. setup hook
diff --git a/pkgs/by-name/mu/muon/setup-hook.sh b/pkgs/by-name/mu/muon/setup-hook.sh
new file mode 100644
index 000000000000..5d8470313b3d
--- /dev/null
+++ b/pkgs/by-name/mu/muon/setup-hook.sh
@@ -0,0 +1,162 @@
+# shellcheck shell=bash disable=2193
+
+# Gets rid of `build.`-prefixed options in `default_options`.
+# See https://docs.muon.build/differences.html#native-true
+muonMesonPatchHook() {
+  find . \
+    -name "meson.build" \
+    -exec sed -i -E "/default_options:\s*\[/,/],/ s/('build\.[^']+'),/# \1 # patched by muonMesonPatchHook/" {} \;
+}
+
+muonConfigurePhase() {
+  runHook preConfigure
+
+  muonConfigureLog=$(mktemp)
+  export muonConfigureLog
+
+  : "${muonBuildDir:=build}"
+
+  local flagsArray=()
+
+  if [ -z "${dontAddPrefix-}" ]; then
+    # shellcheck disable=2154
+    flagsArray+=("-Dprefix=$prefix")
+  fi
+
+  if [ -z "${dontDisableStatic-}" ]; then
+    flagsArray+=("-Ddefault_library=both")
+  fi
+
+  # This most closely reflects meson's configurePhase.
+  # See muon’s `muon option -a`.
+  # shellcheck disable=2154
+  flagsArray+=(
+    "-Dlibdir=${!outputLib}/lib"
+    "-Dlibexecdir=${!outputLib}/libexec"
+    "-Dbindir=${!outputBin}/bin"
+    "-Dsbindir=${!outputBin}/sbin"
+    "-Dincludedir=${!outputInclude}/include"
+    "-Dmandir=${!outputMan}/share/man"
+    "-Dinfodir=${!outputInfo}/share/info"
+    "-Dlocaledir=${!outputLib}/share/locale"
+    "-Dauto_features=${muonAutoFeatures:-enabled}"
+    "-Dwrap_mode=${muonWrapMode:-nodownload}"
+    "-Dbuildtype=${muonBuildType:-plain}"
+  )
+
+  # if pkg-config is in nativeBuildInputs, prefer exec over libpkgconf
+  if command -v pkg-config; then
+    flagsArray+=("-Dmuon.pkgconfig=exec")
+  fi
+
+  # --no-undefined is universally a bad idea on FreeBSD because environ is in the csu
+  # shellcheck disable=2050
+  if [ "@isFreeBSD@" = "true" ]; then
+    flagsArray+=("-Db_lundef=false")
+  fi
+
+  concatTo flagsArray muonFlags muonFlagsArray
+
+  echoCmd "muonConfigurePhase flags" "${flagsArray[@]}"
+
+  TERM=dumb muon setup "${flagsArray[@]}" "$muonBuildDir" | tee "$muonConfigureLog"
+  cd "$muonBuildDir" || {
+    echoCmd "muonConfigurePhase" "could not cd to $muonBuildDir"
+    exit 1
+  }
+
+  runHook postConfigure
+}
+
+muonBuildPhase() {
+  runHook preBuild
+
+  local buildCores=1
+
+  # Parallel building is enabled by default.
+  if [ "${enableParallelBuilding-1}" ]; then
+    buildCores="$NIX_BUILD_CORES"
+  fi
+
+  local flagsArray=(
+    "-j$buildCores"
+  )
+  concatTo flagsArray muonBuildFlags muonBuildFlagsArray
+
+  echoCmd "build flags" "${flagsArray[@]}"
+  TERM=dumb muon samu "${flagsArray[@]}"
+
+  runHook postBuild
+}
+
+muonCheckPhase() {
+  runHook preCheck
+
+  # Parallel checking is enabled by default.
+  local buildCores=1
+  if [ "${enableParallelChecking-1}" ]; then
+    buildCores="$NIX_BUILD_CORES"
+  fi
+
+  local flagsArray=(
+    "-j$buildCores"
+    # disable automatic rebuild
+    "-R"
+    # don't try to display a progress bar, resulting in tons of duplicate lines
+    "-ddots"
+  )
+  concatTo flagsArray muonCheckFlags muonCheckFlagsArray
+
+  echoCmd "muonCheckPhase flags" "${flagsArray[@]}"
+  TERM=dumb muon test "${flagsArray[@]}"
+
+  runHook postCheck
+}
+
+muonInstallPhase() {
+  runHook preInstall
+
+  local flagsArray=()
+
+  concatTo flagsArray muonInstallFlags muonInstallFlagsArray
+
+  echoCmd "muonInstallPhase flags" "${flagsArray[@]}"
+  TERM=dumb muon install "${flagsArray[@]}"
+
+  runHook postInstall
+}
+
+muonFailureHelperHook() {
+  if grep -q "meson.build:[[:digit:]]\+:[[:digit:]]\+: error invalid option 'build\..\+'" "$muonConfigureLog"; then
+    echo "------------------------------"
+    # shellcheck disable=2016
+    echo 'turn on `muonPatchMesonFiles`!'
+    echo "------------------------------"
+  else
+    echo "couldnt find the match"
+  fi
+}
+
+if [ -n "${muonPatchMesonFiles-}" ]; then
+  postPatchHooks+=(muonMesonPatchHook)
+fi
+
+if [ -z "${dontUseMuonConfigure-}" ] && [ -z "${configurePhase-}" ]; then
+  configurePhase=muonConfigurePhase
+fi
+
+# only run the build phase when muon is actually capable of running samu
+# shellcheck disable=2050
+if [ "@embedSamurai@" = "true" ] && [ -z "${dontUseMuonBuild-}" ] && [ -z "${buildPhase-}" ]; then
+  buildPhase=muonBuildPhase
+fi
+
+if [ -z "${dontUseMuonCheck-}" ] && [ -z "${checkPhase-}" ]; then
+  checkPhase=muonCheckPhase
+fi
+
+if [ -z "${dontUseMuonInstall-}" ] && [ -z "${installPhase-}" ]; then
+  installPhase=muonInstallPhase
+fi
+
+failureHooks+=(muonFailureHelperHook)
