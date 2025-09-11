From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_wemeet_3.19.2.400_=E2=86=92_3.26.10.400?=
Date: Thu, 11 Sep 2025 09:09:30 +0000
Message-ID: <441999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441999
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

wemeet

### Upstream version

3.26.10.400

### Nixpkgs version

3.19.2.400

### Changelog

_No response_

### Additional context

At the moment, the application seems to quit quickly, possibly due to issues with audio device recognition or network connectivity.
```
{
  lib,
  stdenv,
  fetchgit,
  pkg-config,
  libpulseaudio,
  openssl,
  xorg,
  fetchurl,
  dpkg,
  makeBinaryWrapper,
  wayland,
  nss,
  freetype,
  autoPatchelfHook,
  fontconfig,
  alsa-lib,
  harfbuzz,
  dbus,
  desktop-file-utils,
  libgcrypt,
  systemd,
  udev,
  libGL,
  libdrm,
  openldap,
  curl,
  nghttp2,
  libunwind,
  libidn2,
  rtmpdump,
  libpsl,
  libkrb5,
  xkeyboard_config,
}:

let
  # for mitigating file transfer crashes
  libwemeetwrap = stdenv.mkDerivation {
    pname = "libwemeetwrap";
    version = "0-unstable-2023-12-14";

    src = fetchgit {
      url = "https://aur.archlinux.org/wemeet-bin.git";
      rev = "6f4b8938dc6728a8a4eb87205f9ce76453cb55da";
      hash = "sha256-rPwEc84gBWMGcFY3Pq/jWJVA3mzyaLP1r0VnPKewCg4=";
    };

    nativeBuildInputs = [ pkg-config ];

    buildInputs = [
      openssl
      libpulseaudio
      xorg.libX11
    ];

    buildPhase = ''
      runHook preBuild

      read -ra openssl_args < <(pkg-config --libs openssl)
      read -ra libpulse_args < <(pkg-config --cflags --libs libpulse)
      $CC $CFLAGS -Wall -Wextra -fPIC -shared \
        "''${openssl_args[@]}" "''${libpulse_args[@]}" \
        -o libwemeetwrap.so wrap.c -D WRAP_FORCE_SINK_HARDWARE

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      install -D --mode=0755 libwemeetwrap.so $out/lib/libwemeetwrap.so

      runHook postInstall
    '';

    meta.license = lib.licenses.unfree;
  };
  selectSystem =
    attrs:
    attrs.${stdenv.hostPlatform.system}
      or (throw "wemeet: ${stdenv.hostPlatform.system} is not supported");
in
stdenv.mkDerivation {
  pname = "wemeet";
  version = "3.26.10.400";

  src = selectSystem {
    x86_64-linux = fetchurl {
      url = "https://updatecdn.meeting.qq.com/cos/9cfd93b10ee81b2fc3ad26357f27ed13/TencentMeeting_0300000000_3.26.10.400_x86_64_default.publish.officialwebsite.deb";
      hash = "sha256-7gN40mkAD/0/k0E+bBNfiMcY+YtIaLWycFoI+hhrjgc=";
    };
    aarch64-linux = fetchurl {
      url = "";
      hash = "";
    };
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    makeBinaryWrapper
  ];

  buildInputs = [
    nss
    xorg.libX11
    xorg.libSM
    xorg.libICE
    xorg.libXtst
    desktop-file-utils
    libpulseaudio
    libgcrypt
    dbus
    systemd
    udev
    libGL
    fontconfig
    freetype
    openssl
    wayland
    libdrm
    harfbuzz
    openldap
    curl
    nghttp2
    libunwind
    alsa-lib
    libidn2
    rtmpdump
    libpsl
    libkrb5
    xkeyboard_config
    xorg.libXrandr
  ];

  installPhase = ''
    runHook preInstall

    substituteInPlace usr/share/applications/wemeetapp.desktop \
      --replace-fail "/opt/wemeet/wemeetapp.sh" "wemeet" \
      --replace-fail "/opt/wemeet/wemeet.svg" "wemeet"
    substituteInPlace opt/wemeet/bin/qt.conf \
      --replace-fail "Prefix = ../" "Prefix = $out/libexec/wemeet"
    install -D --mode=0644 opt/wemeet/wemeet.svg $out/share/icons/hicolor/scalable/apps/wemeet.svg
    cp --recursive usr/share $out/share
    mkdir $out/libexec
    cp --recursive opt/wemeet $out/libexec/wemeet

    runHook postInstall
  '';

  dontStrip = true;

  # set XDG_SESSION_TYPE; unset WAYLAND_DISPLAY getting border shadows to work
  # set QT_STYLE_OVERRIDE solve the color of the font is not visible when using the included Qt
  # set IBUS_USE_PORTAL fix ibus
  preFixup =
    let
      baseWrapperArgs = [
        "--set XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
        "--set QT_STYLE_OVERRIDE fusion"
        "--set IBUS_USE_PORTAL 1"
        "--prefix LD_LIBRARY_PATH : $out/libexec/wemeet/lib:"
        "--prefix LD_PRELOAD : ${libwemeetwrap}/lib/libwemeetwrap.so"
        "--set QT_PLUGIN_PATH $out/libexec/wemeet/plugins"
        "--set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt"
        "--prefix PATH : $out/libexec/wemeet/bin"
      ];
      xwaylandWrapperArgs = baseWrapperArgs ++ [
        "--set XDG_SESSION_TYPE x11"
        "--unset WAYLAND_DISPLAY"
        "--set WEMEET_XWAYLAND 1"
        "--set QT_QPA_PLATFORM xcb"
      ];
    in
    ''
      makeWrapper $out/libexec/wemeet/bin/wemeetapp $out/bin/wemeet \
        ${lib.concatStringsSep " " baseWrapperArgs}
      makeWrapper $out/libexec/wemeet/bin/wemeetapp $out/bin/wemeet-xwayland \
        ${lib.concatStringsSep " " xwaylandWrapperArgs}
    '';

  meta = {
    description = "Tencent Video Conferencing";
    homepage = "https://wemeet.qq.com";
    license = lib.licenses.unfree;
    mainProgram = "wemeet";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ wrvsrx ];
  };
}
```
### Notify maintainers

@wrvsrx

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441999
