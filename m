From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Wed, 25 Nov 2026 22:41:27 +0000
Message-ID: <584981.c7176672552@nixpkgs.nixlore.dev>
In-Reply-To: <584981@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#issuecomment-7176672552
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for the delay. Here's a pretty big diff. Probably need to add the aliases as well so existing users don't break. From my testing, everything's working as expected, but obviously want your review as well.
> 
> ```diff
> diff --git a/pkgs/by-name/ft/fteqw/package.nix b/pkgs/by-name/ft/fteqw/package.nix
> index 87dde31..15a379e 100644
> --- a/pkgs/by-name/ft/fteqw/package.nix
> +++ b/pkgs/by-name/ft/fteqw/package.nix
> @@ -2,61 +2,43 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  cmake,
> -  ninja,
> -  makeWrapper,
> -  pkg-config,
> -  zip,
> -  gettext,
> -  gzip,
> +  addDriverRunpath,
> +  bullet,
>    bzip2,
> +  cmake,
> +  dbus,
> +  ffmpeg,
> +  fontconfig,
>    freetype,
> -  libvorbis,
> -  libmad,
> -  sdl3,
> -  sdl3-mixer,
> -  sdl2-compat,
> -  libpng,
> -  alsa-lib,
> +  gettext,
>    gnutls,
> -  zlib,
> +  libGL,
>    libjpeg,
> -  lame,
> -  vulkan-loader,
> -  vulkan-headers,
> +  libopus,
> +  libpng,
> +  libsForQt5,
> +  libvorbis,
> +  makeWrapper,
> +  ninja,
> +  nix-update-script,
> +  openal,
>    openxr-loader,
> +  pkg-config,
> +  sdl2-compat,
> +  sdl3,
>    speex,
> -  libopus,
> -  ffmpeg_7-full,
> -  libxrandr,
> -  libxcursor,
> -  libxscrnsaver,
> -  libxcb,
> -  libx11,
> -  libxxf86vm,
> -  libxxf86dga,
> -  libxi,
> -  libxkbcommon,
> -  libxdmcp,
> -  fontconfig,
> -  libtasn1,
> -  bullet,
> +  speexdsp,
>    sqlite,
> -  openexr,
> -  addDriverRunpath,
> -  libGL,
> -  wayland,
> -  wayland-protocols,
> -  expat,
> -  libidn2,
> -  p11-kit,
> -  libsForQt5,
> -  version ? "2025-09-27",
> -}@attrs:
> +  vulkan-headers,
> +  vulkan-loader,
> +  zip,
> +  zlib,
> +  withQccGui ? true,
> +}:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "fteqw";
> -  version = version;
> +  version = "2025-09-27";
>  
>    src = fetchFromGitHub {
>      owner = "fte-team";
> @@ -65,108 +47,60 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-C6v7lxuqsqX/Wo6oKi5yeD8QNYTg5wFxWo03qGszkQ8=";
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "/bin/echo" "echo" \
> +      --replace-fail 'EMBED_PLUGIN_META(irc "MPQ' 'EMBED_PLUGIN_META(mpq "MPQ'
> +  '';
> +
>    nativeBuildInputs = [
>      cmake
>      ninja
> -    makeWrapper
>      pkg-config
>      zip
>      gettext
> -    vulkan-headers
> -    libsForQt5.qtbase
> -    libsForQt5.wrapQtAppsHook
> -  ];
> +    makeWrapper
> +  ]
> +  ++ lib.optional withQccGui libsForQt5.wrapQtAppsHook;
>  
>    buildInputs = [
> -    gzip
> +    zlib
>      bzip2
> +    libpng
> +    libjpeg
> +    freetype
> +    fontconfig
>      libvorbis
> -    libmad
>      sdl3
> -    sdl3-mixer
> +    # imgtool
>      sdl2-compat
> -    libGL
> -    libpng
> -    alsa-lib
> -    gnutls
> -    freetype
> -    libjpeg
> -    lame
> -    bullet
> -    vulkan-loader
> +    vulkan-headers
>      openxr-loader
> -    speex
> -    libopus
> -    ffmpeg_7-full
> -    libxrandr
> -    libxcursor
> -    libxscrnsaver
> -    libxcb
> -    libxkbcommon
> -    libxdmcp
> -    fontconfig
> -    libtasn1
> -    wayland
> -    wayland-protocols
> -    expat
> -    libidn2
> -    p11-kit
> +    bullet
> +    ffmpeg
> +    gnutls
> +    dbus
> +  ]
> +  ++ lib.optionals withQccGui [
> +    libsForQt5.qtbase
>      libsForQt5.qscintilla
> -    libsForQt5.qwt
>    ];
>  
> -  postFixup =
> -    let
> -      libs = [
> -        addDriverRunpath.driverLink
> -
> -        # gl/gl_vidlinuxglx.c
> -        libx11
> -        libxrandr
> -        libxxf86vm
> -        libxxf86dga
> -        libxi
> -        libxcursor
> -        libGL
> -
> -        libvorbis
> -
> -        sqlite # server/sv_sql.c
> -
> -        vulkan-loader
> -        sdl3
> -        # sdl2-compat
> -        # SDL2 # a lot of different files
> -        gnutls # common/net_ssl_gnutls.c
> -        openexr # client/image.c
> -
> -        (placeholder "out")
> -      ];
> -      svlibs = [
> -        sqlite # server/sv_sql.c
> -        gnutls # common/net_ssl_gnutls.c
> -        openexr # client/image.c
> -
> -        (placeholder "out")
> -      ];
> -    in
> -    ''
> -      wrapProgram $out/bin/fteqw \
> -        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libs}"
> -      wrapProgram $out/bin/fteqw-sv \
> -        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath svlibs}"
> -    '';
> -
> -  hardeningDisable = [ "fortify" ];
> -
>    cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_C_STANDARD" "11")
> +    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "11")
> +    (lib.cmakeFeature "FTE_INSTALL_BINDIR" "bin")
> +    (lib.cmakeBool "FTE_DEP_SDL3" true)
>      (lib.cmakeBool "FTE_TOOL_IQM" true)
>      (lib.cmakeBool "FTE_TOOL_IMAGE" true)
>      (lib.cmakeBool "FTE_TOOL_QTV" true)
>      (lib.cmakeBool "FTE_TOOL_MASTER" true)
>      (lib.cmakeBool "FTE_TOOL_QCVM" true)
>      (lib.cmakeBool "FTE_TOOL_QCC" true)
> -    (lib.cmakeBool "FTE_TOOL_QCCGUI" true)
> +    (lib.cmakeBool "FTE_TOOL_QCCGUI" withQccGui)
>      (lib.cmakeBool "FTE_TOOL_HTTPSV" true)
>      (lib.cmakeBool "FTE_MENU_SYS" true)
>      (lib.cmakeBool "FTE_CSADDON" true)
> @@ -181,7 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "FTE_PLUG_QI" true)
>      (lib.cmakeBool "FTE_PLUG_QUAKE3" true)
>      (lib.cmakeBool "FTE_PLUG_XMPP" true)
> -    (lib.cmakeBool "FTE_DEP_SDL3" true)
>      (lib.cmakeBool "FTE_PLUG_CEF" false)
>      (lib.cmakeBool "FTE_PLUG_ODE" false)
>      (lib.cmakeBool "FTE_PLUG_NAMEMAKER" false)
> @@ -189,35 +122,59 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "FTE_PLUG_X11SV" false)
>    ];
>  
> -  CFLAGS = [
> -    "-std=gnu11"
> -  ];
> -  CXXFLAGS = [
> -    "-std=gnu++11"
> -  ];
> +  # https://github.com/fte-team/fteqw/issues/472
> +  hardeningDisable = [ "fortify" ];
>  
> -  enableParallelBuilding = true;
> -  postPatch = ''
> -    substituteInPlace ./CMakeLists.txt \
> -      --replace "/bin/echo" "echo"
> -  '';
> +  # strip drops the zip metadata appended to plugins
> +  stripExclude = [ "fteplug_*.so" ];
>  
> -  postInstall = ''
> -    mv $out/games $out/bin
> -  '';
> +  dontWrapQtApps = true;
> +
> +  postFixup =
> +    let
> +      svLibs = [
> +        gnutls
> +        sqlite
> +      ];
> +      clLibs = svLibs ++ [
> +        libGL
> +        vulkan-loader
> +        libvorbis
> +        openal
> +        speex
> +        speexdsp
> +        libopus
> +      ];
> +    in
> +    # client dlopens through SDL_LoadObject, so its own rpath is never searched
> +    ''
> +      wrapProgram $out/bin/fteqw \
> +        --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath clLibs}"
> +      patchelf --add-rpath "${lib.makeLibraryPath svLibs}" $out/bin/fteqw-sv
> +    ''
> +    + lib.optionalString withQccGui ''
> +      wrapQtApp $out/bin/fteqccgui
> +    '';
> +
> +  passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      description = "Hybrid and versatile game engine";
> -    homepage = "https://fteqw.org";
>      longDescription = ''
> -      FTE is a game engine baed on QuakeWorld able to
> +      FTE is a game engine based on QuakeWorld able to
>        play games such as Quake 1, 2, 3, and Hexen 2.
>        It includes various features such as extended map
>        limits, vulkan and OpenGL renderers, a dedicated
>        server, and fteqcc, for easier QuakeC development
>      '';
> -    maintainers = with lib.maintainers; [ necrophcodr ];
> +
> +    homepage = "https://fteqw.org";
>      license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [
> +      necrophcodr
> +      keenanweaver
> +    ];
> +    mainProgram = "fteqw";
>      platforms = lib.platforms.linux;
>    };
>  })
> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> index 06a3ae4..4183f1f 100644
> --- a/pkgs/top-level/aliases.nix
> +++ b/pkgs/top-level/aliases.nix
> @@ -993,6 +993,8 @@ mapAliases {
>    frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
>    frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
>    fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
> +  fteqcc = warnAlias "'fteqcc' has been merged into 'fteqw'" fteqw; # Added 2026-11-08
> +  fteqw-dedicated = warnAlias "'fteqw-dedicated' has been merged into 'fteqw'; the server binary is now 'fteqw-sv'" fteqw; # Added 2026-11-08
>    fuse2 = throw "'fuse2' has been removed because it has reached end of life."; # Added 2026-10-25
>    fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
>    fuse-ext2 = throw "'fuse-ext2' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-08-05
> ```

Good guess, but unfortunately broken. I'll have to look deeper into this, if you want to maintain this. The "fix" proposed here actually completely breaks multiplayer.
