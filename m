From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_fcast-receiver_2.2.1_=E2=86=92_3.0.4?=
Date: Sat, 28 Nov 2026 04:04:51 +0000
Message-ID: <594446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594446
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Package name

fcast-receiver

### Upstream version

3.0.4

### Nixpkgs version

2.2.1

### Changelog

https://github.com/futo-org/fcast/releases/tag/desktop-receiver-3.0.4

### Additional context

Both fcast-receiver and fcast-client are out of date and need to be updated.

I had AI generate an updated package.nix for fcast-receiver based on 3.0.4. I've verified it works on my system and doesn't appear to be having any issues, however, I'm not sure about if this is the right way to handle this or not. 

```
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitLab,
  fetchgit,
  fetchurl,
  pkg-config,
  autoPatchelfHook,
  clang,
  lld,
  meson,
  ninja,
  cmake,
  nasm,
  flex,
  bison,
  python3,
  git,
  wrapGAppsHook3,
  glib,
  glib-networking,
  pango,
  harfbuzz,
  fribidi,
  cairo,
  pixman,
  graphene,
  json-glib,
  freetype,
  fontconfig,
  expat,
  pcre2,
  libffi,
  zlib,
  libpng,
  libjpeg,
  openssl,
  libsoup_3,
  libxml2,
  libpsl,
  nghttp2,
  libogg,
  libvorbis,
  libtheora,
  libopus,
  flac,
  dav1d,
  libass,
  srtp,
  srt,
  wavpack,
  libva,
  libgudev,
  alsa-lib,
  libpulseaudio,
  pipewire,
  libnice,
  libheif,
  shaderc,
  vulkan-loader,
  wayland,
  libxkbcommon,
  libGL,
  libx11,
  libxcursor,
  libxi,
  libxrandr,
  libxcb,
  libsysprof-capture,
  orc,
  util-linux,
  libselinux,
  libsepol,
  sqlite,
  zstd,
  libthai,
  libdatrie,
  libxdmcp,
  libxau,
  libdeflate,
  lerc,
  xz,
  libwebp,
  libepoxy,
  systemd,
  libxtst,
  libunistring,
}: let
  # Match the native media sources pinned by the official 3.0.4 Flatpak.
  gstreamerSrc = fetchFromGitLab {
    domain = "gitlab.futo.org";
    owner = "fcast";
    repo = "gstreamer";
    rev = "5172278ccee7353f1e142bbf3e5a2d8d45525992";
    hash = "sha256-iiNY+kJyLYoDtx+HDErz+5xZtSrWF0aLk1ooOF62Tko=";
  };
  gstreamerBuildSrc = fetchFromGitLab {
    domain = "gitlab.futo.org";
    owner = "fcast";
    repo = "gstreamer-src";
    rev = "a27e9b7a8a4ff9065891854fa85b315c9683e6ac";
    hash = "sha256-md5hqPzNxlaXFKn6jwbOyzrMCV60WYzzFpAsnPm1OwY=";
  };
  ffmpegSrc = fetchgit {
    url = "https://gitlab.freedesktop.org/gstreamer/meson-ports/ffmpeg.git";
    rev = "cde7209117ec2be9da087b9e5f96d48450fdecd2";
    fetchSubmodules = false;
    hash = "sha256-1S+QMj3BeYFRtsUZPkqXJmxGICP9mz0TFALUaHNpqT4=";
  };
  libniceSrc = fetchurl {
    url = "https://libnice.freedesktop.org/releases/libnice-0.1.23.tar.gz";
    sha256 = "618fc4e8de393b719b1641c1d8eec01826d4d39d15ade92679d221c7f5e4e70d";
  };
in
  rustPlatform.buildRustPackage rec {
    pname = "fcast-receiver";
    version = "3.0.4";

    src = fetchFromGitLab {
      domain = "gitlab.futo.org";
      owner = "videostreaming";
      repo = "fcast";
      rev = "a3b28b4a7ad4c9ece30cc5915a460ba8a740f071"; # desktop-receiver-3.0.4
      fetchSubmodules = true; # libplacebo and its nested source dependencies
      hash = "sha256-ujMlXNg6bObQXZSVKthMkXJW9M+iTdGVUuDETyk+AeY=";
    };

    cargoDeps = rustPlatform.fetchCargoVendor {
      name = "${pname}-${version}-vendor";
      inherit src;
      hash = "sha256-mI7Io8emoxs9B54AJGSmf5+2UoTaZ3s5prGu3e+zmgY=";
    };

    buildAndTestSubdir = "receivers/desktop";
    doCheck = false;
    dontUseCmakeConfigure = true;
    dontUseMesonConfigure = true;
    dontUseNinjaBuild = true;
    dontUseNinjaInstall = true;

    nativeBuildInputs = [
      pkg-config
      # The static GStreamer helper omits other native libraries' RPATHs.
      autoPatchelfHook
      clang
      lld
      meson
      ninja
      cmake
      nasm
      flex
      bison
      (python3.withPackages (ps: [ps.jinja2 ps.packaging ps.setuptools]))
      git
      rustPlatform.bindgenHook
      wrapGAppsHook3
    ];

    buildInputs = [
      stdenv.cc.cc.lib
      glib
      glib-networking
      pango
      harfbuzz
      fribidi
      cairo
      pixman
      graphene
      json-glib
      freetype
      fontconfig
      expat
      pcre2
      libffi
      zlib
      libpng
      libjpeg
      openssl
      libsoup_3
      libxml2
      libpsl
      nghttp2
      libogg
      libvorbis
      libtheora
      libopus
      flac
      dav1d
      libass
      srtp
      srt
      wavpack
      libva
      libgudev
      alsa-lib
      libpulseaudio
      pipewire
      libnice
      libheif
      shaderc
      vulkan-loader
      wayland
      libxkbcommon
      libGL
      libx11
      libxcursor
      libxi
      libxrandr
      libxcb
      libsysprof-capture
      orc
      # The static GStreamer link query also resolves system libraries' private metadata.
      util-linux
      libselinux
      libsepol
      sqlite
      zstd
      libthai
      libdatrie
      libxdmcp
      libxau
      libdeflate
      lerc
      xz
      libwebp
      libepoxy
      systemd
      libxtst
      libunistring
    ];

    env = {
      GSTREAMER_SRC_SCOPE = "gstreamer";
      GSTREAMER_SRC_OFFLINE = "1";
      GSTREAMER_SRC_REF = "5172278ccee7353f1e142bbf3e5a2d8d45525992";
      GSTREAMER_SRC_PATCHES = "${gstreamerBuildSrc}/patches";
    };

    postPatch = ''
      cp -r ${gstreamerSrc} gstreamer
      chmod -R u+w gstreamer
      cp -r ${ffmpegSrc} gstreamer/subprojects/FFmpeg
      tar -xf ${libniceSrc} -C gstreamer/subprojects
      chmod -R u+w gstreamer
      patchShebangs gstreamer crates/libplacebo-sys/libplacebo

      # Reuse genuine system Orc rather than the wrap's unpinned main branch.
      substituteInPlace gstreamer/meson.options \
        --replace-fail "choices: ['system', 'subproject', 'auto'], value: 'subproject'" \
                       "choices: ['system', 'subproject', 'auto'], value: 'system'"

      # rustPlatform supplies GCC; use a compatible multipass linker flag.
      substituteInPlace .cargo/config.toml \
        --replace-fail "link-arg=--ld-path=wild" "link-arg=-fuse-ld=lld"

      export GSTREAMER_SRC_SOURCE="$PWD/gstreamer"
      export GSTREAMER_SRC_BUILD_ROOT="$PWD/target/gst-static"
    '';

    preBuild = ''
      export GSTREAMER_SRC_JOBS="$NIX_BUILD_CORES"
      # Prevent the upstream helper from synthesizing empty sysprof metadata.
      pkg-config --print-errors --exists sysprof-capture-4
    '';

    postInstall = ''
      mv $out/bin/desktop-receiver $out/bin/fcast-receiver
      install -Dm644 .flatpak/org.fcast.Receiver.desktop \
        $out/share/applications/org.fcast.Receiver.desktop
      install -Dm644 .flatpak/org.fcast.Receiver.metainfo.xml \
        $out/share/metainfo/org.fcast.Receiver.metainfo.xml
      install -Dm644 receivers/assets/icons/app/icon512.png \
        $out/share/icons/hicolor/512x512/apps/org.fcast.Receiver.png
    '';

    preFixup = ''
      gappsWrapperArgs+=(
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
        libGL
        fontconfig
        libxkbcommon
        libx11
        libxcursor
        libxi
        libxrandr
        libxcb
        wayland
        vulkan-loader
      ]}
      )
    '';

    meta = {
      description = "Native FCast media streaming receiver";
      homepage = "https://fcast.org/";
      changelog = "https://github.com/futo-org/fcast/releases/tag/desktop-receiver-${version}";
      license = lib.licenses.gpl3Only;
      mainProgram = "fcast-receiver";
      platforms = ["x86_64-linux"];
    };
  }
```

### Notify maintainers

@ymstnt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594446
