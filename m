From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zeroad{,-data,-unwrapped}: drop
Date: Sun, 08 Nov 2026 17:31:42 +0000
Message-ID: <585016.patch.b1d7086fb773@nixpkgs.nixlore.dev>
In-Reply-To: <585016@nixpkgs.nixlore.dev>
References: <585016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585016/commits/b1d7086fb773ea89ab8b6d0cd05678ac3153b671
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the time we've been waiting for upstream to migrate off of the
end-of-life spidermonkey 128, spidermonkey 140 finished its whole
release cycle and is now eol. upstream's current migration efforts are
*still* focused on 140: https://gitea.wildfiregames.com/0ad/0ad/pulls/9111,
and have not changed status in several months. the same thing happened
for spidermonkey 115: https://github.com/NixOS/nixpkgs/pull/492298. this
is simply unacceptable; regardless of whether they're in a trusted
context or not, one *cannot* take a dependency on something with as much
attack surface and with as many vulnerability fixes released every two
weeks as spidermonkey and then not do the work to keep it up-to-date.
this is unfortunate, but zeroad being behind has plagued us in nixpkgs
for literal years and it's time for that to stop.
---
 pkgs/by-name/ze/zeroad-data/package.nix       |  30 ---
 pkgs/by-name/ze/zeroad-unwrapped/package.nix  | 197 ------------------
 .../ze/zeroad-unwrapped/rootdir_env.patch     |  41 ----
 pkgs/by-name/ze/zeroad/package.nix            |  36 ----
 pkgs/top-level/aliases.nix                    |   3 +
 5 files changed, 3 insertions(+), 304 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zeroad-data/package.nix
 delete mode 100644 pkgs/by-name/ze/zeroad-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
 delete mode 100644 pkgs/by-name/ze/zeroad/package.nix

diff --git a/pkgs/by-name/ze/zeroad-data/package.nix b/pkgs/by-name/ze/zeroad-data/package.nix
deleted file mode 100644
index 3e9317962721..000000000000
--- a/pkgs/by-name/ze/zeroad-data/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zeroad-unwrapped,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "0ad-data";
-  inherit (zeroad-unwrapped) version;
-
-  src = fetchurl {
-    url = "https://releases.wildfiregames.com/0ad-${finalAttrs.version}-unix-data.tar.xz";
-    hash = "sha256-6ESzCuIQLEfgpP/y8ODvBboM67GJCqcidvoSRXw5Um8=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/0ad
-    cp -r binaries/data $out/share/0ad/
-  '';
-
-  meta = {
-    description = "Free, open-source game of ancient warfare -- data files";
-    homepage = "https://play0ad.com/";
-    license = lib.licenses.cc-by-sa-30;
-    maintainers = with lib.maintainers; [ chvp ];
-    platforms = lib.platforms.linux;
-    hydraPlatforms = [ ];
-  };
-})
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
deleted file mode 100644
index 5ea883a02ff2..000000000000
--- a/pkgs/by-name/ze/zeroad-unwrapped/package.nix
+++ /dev/null
@@ -1,197 +0,0 @@
-{
-  stdenv,
-  lib,
-  perl,
-  fetchurl,
-  fetchpatch,
-  python3,
-  fmt_9,
-  libidn,
-  pkg-config,
-  spidermonkey_128,
-  boost,
-  icu,
-  libxml2,
-  libpng,
-  libsodium,
-  libjpeg,
-  zlib,
-  curl,
-  libogg,
-  libvorbis,
-  enet,
-  miniupnpc,
-  openal,
-  libGLU,
-  libGL,
-  xorgproto,
-  libx11,
-  libxcursor,
-  nspr,
-  SDL2,
-  gloox,
-  nvidia-texture-tools,
-  premake5,
-  cxxtest,
-  freetype,
-  withEditor ? true,
-  wxwidgets_3_2,
-}:
-
-# You can find more instructions on how to build 0ad here:
-# https://gitea.wildfiregames.com/0ad/0ad/wiki/BuildInstructions
-
-let
-  # When updating 0 A.D., check for necessary SpiderMonkey patches here:
-  # https://gitea.wildfiregames.com/0ad/0ad/src/branch/main/libraries/source/spidermonkey/patches
-  spidermonkey = spidermonkey_128.overrideAttrs (old: {
-    # Fix segfault during GUI GC (fixed in v140)
-    # https://bugzilla.mozilla.org/show_bug.cgi?id=1982134
-    patches = old.patches or [ ] ++ [
-      (fetchpatch {
-        name = "fix-extra-gc-tracing.patch";
-        url = "https://github.com/mozilla-firefox/firefox/commit/bf1994b05baea60f84309475cd544fe89acf82f2.patch";
-        hash = "sha256-3sTcZb34yHheqK7O9aHSwMife3uJnf3us+0sPJ2NzKs=";
-      })
-    ];
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "0ad";
-  version = "0.28.0";
-
-  src = fetchurl {
-    url = "https://releases.wildfiregames.com/0ad-${finalAttrs.version}-unix-build.tar.xz";
-    hash = "sha256-J+IXdV73apIv5Y2/WT2W5Utu0jddI/VIw1YZqmvVpCo=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    spidermonkey
-    boost
-    icu
-    libxml2
-    libpng
-    libjpeg
-    zlib
-    curl
-    libogg
-    libvorbis
-    enet
-    miniupnpc
-    openal
-    libidn
-    libGLU
-    libGL
-    xorgproto
-    libx11
-    libxcursor
-    nspr
-    SDL2
-    gloox
-    nvidia-texture-tools
-    libsodium
-    fmt_9
-    freetype
-    premake5
-    cxxtest
-  ]
-  ++ lib.optional withEditor wxwidgets_3_2;
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-I${xorgproto}/include"
-      "-I${libx11.dev}/include"
-      "-I${libxcursor.dev}/include"
-      "-I${SDL2}/include/SDL2"
-      "-I${fmt_9.dev}/include"
-      "-I${nvidia-texture-tools.dev}/include"
-    ];
-
-    NIX_CFLAGS_LINK = toString [
-      "-L${nvidia-texture-tools.lib}/lib/static"
-    ];
-  };
-
-  patches = [
-    ./rootdir_env.patch
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    # Delete shipped libraries which we don't need.
-    rm -rf libraries/source/{cxxtest-4.4,nvtt,premake-core,spidermonkey,spirv-reflect}
-
-    # Build remaining library dependencies (should be fcollada only)
-    pushd libraries
-    ./build-source-libs.sh \
-      --with-system-cxxtest \
-      --with-system-nvtt \
-      --with-system-mozjs \
-      --with-system-premake \
-      -j$NIX_BUILD_CORES
-    popd
-
-    # Update Makefiles
-    pushd build/workspaces
-    ./update-workspaces.sh \
-      --with-system-premake5 \
-      --with-system-cxxtest \
-      --with-system-nvtt \
-      --with-system-mozjs \
-      ${lib.optionalString (!withEditor) "--without-atlas"} \
-      --bindir="$out"/bin \
-      --libdir="$out"/lib/0ad \
-      --without-tests \
-      -j $NIX_BUILD_CORES
-    popd
-
-    # Move to the build directory.
-    pushd build/workspaces/gcc
-
-    runHook postConfigure
-  '';
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    popd
-
-    # Copy executables.
-    install -Dm755 binaries/system/pyrogenesis "$out"/bin/0ad
-    ${lib.optionalString withEditor ''
-      install -Dm755 binaries/system/ActorEditor "$out"/bin/ActorEditor
-    ''}
-
-    # Copy l10n data.
-    install -Dm755 -t $out/share/0ad/data/l10n binaries/data/l10n/*
-
-    # Copy libraries.
-    install -Dm644 -t $out/lib/0ad        binaries/system/*.so
-
-    # Copy icon.
-    install -D build/resources/0ad.png     $out/share/icons/hicolor/128x128/apps/0ad.png
-    install -D build/resources/0ad.desktop $out/share/applications/0ad.desktop
-  '';
-
-  meta = {
-    description = "Free, open-source game of ancient warfare";
-    homepage = "https://play0ad.com/";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21
-      mit
-      cc-by-sa-30
-      lib.licenses.zlib # otherwise masked by pkgs.zlib
-    ];
-    maintainers = with lib.maintainers; [ chvp ];
-    platforms = lib.subtractLists lib.platforms.i686 lib.platforms.linux;
-    mainProgram = "0ad";
-  };
-})
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch b/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
deleted file mode 100644
index c4dc16e076e5..000000000000
--- a/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/source/ps/GameSetup/Paths.cpp b/source/ps/GameSetup/Paths.cpp
-index 4a692713..c393e7d5 100644
---- a/source/ps/GameSetup/Paths.cpp
-+++ b/source/ps/GameSetup/Paths.cpp
-@@ -166,34 +166,9 @@ Paths::Paths(const CmdLineArgs& args)
- }
- 
- 
--/*static*/ OsPath Paths::Root(const OsPath& argv0)
-+/*static*/ OsPath Paths::Root([[maybe_unused]] const OsPath& argv0)
- {
--#if OS_ANDROID
--	return OsPath("/sdcard/0ad"); // TODO: this is kind of bogus
--#else
--
--	// get full path to executable
--	OsPath pathname = sys_ExecutablePathname();	// safe, but requires OS-specific implementation
--	if(pathname.empty())	// failed, use argv[0] instead
--	{
--		errno = 0;
--		pathname = wrealpath(argv0);
--		if(pathname.empty())
--			WARN_IF_ERR(StatusFromErrno());
--	}
--
--	// make sure it's valid
--	if(!FileExists(pathname))
--	{
--		LOGERROR("Cannot find executable (expected at '%s')", pathname.string8());
--		WARN_IF_ERR(StatusFromErrno());
--	}
--
--	for(size_t i = 0; i < 2; i++)	// remove "system/name.exe"
--		pathname = pathname.Parent();
--	return pathname;
--
--#endif
-+        return OsPath(getenv("ZEROAD_ROOTDIR"));
- }
- 
- /*static*/ OsPath Paths::RootData([[maybe_unused]] const OsPath& argv0)
diff --git a/pkgs/by-name/ze/zeroad/package.nix b/pkgs/by-name/ze/zeroad/package.nix
deleted file mode 100644
index 68fdc993daff..000000000000
--- a/pkgs/by-name/ze/zeroad/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  buildEnv,
-  makeWrapper,
-  zeroad-unwrapped,
-  zeroad-data,
-}:
-
-assert zeroad-unwrapped.version == zeroad-data.version;
-
-buildEnv {
-  pname = "zeroad";
-  inherit (zeroad-unwrapped) version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  paths = [
-    zeroad-unwrapped
-    zeroad-data
-  ];
-
-  pathsToLink = [
-    "/"
-    "/bin"
-  ];
-
-  postBuild = ''
-    for i in $out/bin/*; do
-      wrapProgram "$i" \
-        --set ZEROAD_ROOTDIR "$out/share/0ad"
-    done
-  '';
-
-  meta = zeroad-unwrapped.meta // {
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06a3ae4b104f..0840da7f6efa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3327,6 +3327,9 @@ mapAliases {
   zeal-qt5 = warnAlias "'zeal-qt5' has been removed from nixpkgs. Please use 'zeal' instead" zeal; # Added 2025-08-31
   zeal-qt6 = warnAlias "'zeal-qt6' has been renamed to 'zeal'" zeal; # Added 2025-08-31
   zed = throw "'zed' has been removed. Use 'super' instead."; # Added 2026-09-04
+  zeroad = throw "'zeroad' has been removed, as it depended on a long end-of-life SpiderMonkey"; # Added 2026-11-08
+  zeroad-data = throw "'zeroad-data' has been removed, as 'zeroad' depended on a long end-of-life SpiderMonkey"; # Added 2026-11-08
+  zeroad-unwrapped = throw "'zeroad-unwrapped' has been removed, as it depended on a long end-of-life SpiderMonkey"; # Added 2026-11-08
   zeroadPackages.zeroad = throw "'zeroadPackages.zeroad' has been renamed to/replaced by 'zeroad'"; # Converted to throw 2025-10-27
   zeroadPackages.zeroad-data = throw "'zeroadPackages.zeroad-data' has been renamed to/replaced by 'zeroad-data'"; # Converted to throw 2025-10-27
   zeroadPackages.zeroad-unwrapped = throw "'zeroadPackages.zeroad-unwrapped' has been renamed to/replaced by 'zeroad-unwrapped'"; # Converted to throw 2025-10-27
