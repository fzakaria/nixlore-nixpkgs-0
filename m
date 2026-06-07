From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmplay2: yt-dlp update
Date: Sun, 07 Jun 2026 19:06:55 +0000
Message-ID: <522179.c4643715892@nixpkgs.nixlore.dev>
In-Reply-To: <522179@nixpkgs.nixlore.dev>
References: <522179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522179#issuecomment-4643715892
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"This took longer than expected – I attempted to add yt-dlp as a proper dependency rather than relying on qmplay2’s own download‑and‑auto‑update"

nixpkgs yt-dlp already handles the deno requirement correctly https://github.com/NixOS/nixpkgs/pull/460892

qmplay2 by default downloads yt-dlp into ~/.local/share/QMPlay2/​

qmplay2 support custom path for yt-dlp at YouTubeDL.cpp, so qmplay can not download its own yt-dlp if custom path provided.

We do 3 things, first replace the getYtDlpFileName() in getFilePath() with the nix store path to yt-dlp at
```
QString YouTubeDL::getFilePath()
{
    if (auto customPath = getCustomFilePath(); !customPath.isEmpty())
        return customPath;
    return QMPlay2Core.getSettingsDir() + getYtDlpFileName(); // return /nix/store/...
}
```
second, force YouTubeDL::download() to return early by replacing its custom-path guard with if (true) as if we have custom path
```
    if (!getCustomFilePath().isEmpty()) // if (true)
    {
        qInfo() << "\"youtube-dl\" is not downloading to custom path";
        return false;
    }
```
https://github.com/user-attachments/assets/18946e90-bd0a-4913-92e5-33362132d65a

no wrappers no path manipulations.

In this way we save ability of user take its own custom yt-dlp and change auto downloaded (default) and default is already changed with nixpkgs version with js rutime, also user can create overlay on yt-dlp package and change default runtime on other

about auto update in qmplay
```
bool YouTubeDL::update()
{
    if (QMPlay2Core.getSettings().getBool("YtDl/DontAutoUpdate"))
        return true;
    ...
    startProcess(QStringList() << "-U" << m_commonArgs);
```
this function is run yt-dlp -U, but nixpkgs version already [patched](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/yt/yt-dlp/package.nix#L47) this
```
else if (m_process.exitCode() == 0 && !updateOutput.contains(QRegularExpression(R"(up\Wto\Wdate)")))
```
If up to date nothing happens
```
>   $ /nix/store/wbdak46q8mmkca708mqj2nqc7y1c95cl-yt-dlp-2026.03.17/bin/yt-dlp -U
Latest version: stable@2026.03.17 from yt-dlp/yt-dlp
yt-dlp is up to date (stable@2026.03.17 from yt-dlp/yt-dlp)
```
If not up to date "yt-dlp -U" will write "Nixpkgs/NixOS likely already contain an updated version..." and exit with code 0, next in this function, user will read message from qmplay2 "youtube-dl has been successfully updated!". Here we do third sed and change message on "yt-dlp is managed by your package manager, please update your system")

https://github.com/user-attachments/assets/d8ac55f5-3881-421b-8137-64bdaa44fded

So yt-dlp will work as originally intended

https://github.com/user-attachments/assets/58042879-3fc4-424d-a51b-f22734deaa11

i test this at flake and everything working as i see

@ProxyVT
@kashw2

diff
```
--- orig 2026-06-08 23:16:52.199654780 +0300
+++ update 2026-06-08 23:17:03.097194901 +0300
@@ -24,6 +24,7 @@
   vulkan-headers,
   vulkan-tools,
   rubberband,
+  yt-dlp,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -47,6 +48,18 @@
     cp -va ${sources.qmvk.src}/* qmvk/
     chmod --recursive 744 qmvk
     popd
+
+    sed -i 's|QMPlay2Core\.getSettingsDir() + getYtDlpFileName()|"${lib.getExe yt-dlp}"|g' src/qmplay2/YouTubeDL.cpp
+    sed -i 's|if (!getCustomFilePath().isEmpty())|if (true) // nix managed path|g' src/qmplay2/YouTubeDL.cpp
+    substituteInPlace src/qmplay2/YouTubeDL.cpp --replace-fail \
+        'tr("\"youtube-dl\" has been successfully updated!")' \
+        'tr("\"yt-dlp\" is managed by your package manager, please update your system")'
+
+    grep -q '${lib.getExe yt-dlp}' src/qmplay2/YouTubeDL.cpp || {
+      echo "ERROR: yt-dlp path substitution failed, check changes at YouTubeDL.cpp"
+      grep -n "getSettingsDir\|getYtDlpFileName\|m_ytDlPath" src/qmplay2/YouTubeDL.cpp
+      exit 1
+    }
   '';

   nativeBuildInputs = [
@@ -60,6 +73,7 @@
   buildInputs = [
     alsa-lib
     ffmpeg
+    yt-dlp
     fribidi
     game-music-emu
     libxdmcp
```
```
{
  lib,
  stdenv,
  alsa-lib,
  callPackage,
  cmake,
  ffmpeg,
  fribidi,
  game-music-emu,
  libxdmcp,
  libxv,
  libass,
  libcddb,
  libcdio,
  libpulseaudio,
  libsidplayfp,
  libva,
  libxcb,
  ninja,
  pkg-config,
  qt5,
  qt6,
  taglib,
  vulkan-headers,
  vulkan-tools,
  rubberband,
  yt-dlp,
  # Configurable options
  qtVersion ? "6", # Can be 5 or 6
}:

let
  sources = callPackage ./sources.nix { };
  vulkan-headers-qmplay2 = vulkan-headers.overrideAttrs (oldAttrs: {
    inherit (sources.vulkan-headers-qmplay2) version src;
  });
in
assert lib.elem qtVersion [
  "5"
  "6"
];
stdenv.mkDerivation (finalAttrs: {
  pname = sources.qmplay2.pname + "-qt" + qtVersion;
  inherit (sources.qmplay2) version src;

  postPatch = ''
    pushd src
    cp -va ${sources.qmvk.src}/* qmvk/
    chmod --recursive 744 qmvk
    popd

    sed -i 's|QMPlay2Core\.getSettingsDir() + getYtDlpFileName()|"${lib.getExe yt-dlp}"|g' src/qmplay2/YouTubeDL.cpp
    sed -i 's|if (!getCustomFilePath().isEmpty())|if (true) // nix managed path|g' src/qmplay2/YouTubeDL.cpp
    substituteInPlace src/qmplay2/YouTubeDL.cpp --replace-fail \
        'tr("\"youtube-dl\" has been successfully updated!")' \
        'tr("\"yt-dlp\" is managed by your package manager, please update your system")'

    grep -q '${lib.getExe yt-dlp}' src/qmplay2/YouTubeDL.cpp || {
      echo "ERROR: yt-dlp path substitution failed, check changes at YouTubeDL.cpp"
      grep -n "getSettingsDir\|getYtDlpFileName\|m_ytDlPath" src/qmplay2/YouTubeDL.cpp
      exit 1
    }
  '';

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
  ]
  ++ lib.optionals (qtVersion == "6") [ qt6.wrapQtAppsHook ]
  ++ lib.optionals (qtVersion == "5") [ qt5.wrapQtAppsHook ];

  buildInputs = [
    alsa-lib
    ffmpeg
    yt-dlp
    fribidi
    game-music-emu
    libxdmcp
    libxv
    libass
    libcddb
    libcdio
    libpulseaudio
    libsidplayfp
    libva
    libxcb
    taglib
    vulkan-headers-qmplay2
    vulkan-tools
  ]
  ++ lib.optionals (qtVersion == "6") [
    rubberband
    qt6.qt5compat
    qt6.qtbase
    qt6.qtsvg
    qt6.qttools
  ]
  ++ lib.optionals (qtVersion == "5") [
    qt5.qtbase
    qt5.qttools
  ];

  strictDeps = true;

  # Because we think it is better to use only lowercase letters!
  # But sometimes we come across case-insensitive filesystems...
  postInstall = ''
    [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
  '';

  passthru = {
    inherit sources;
  };

  meta = {
    homepage = "https://github.com/zaps166/QMPlay2/";
    description = "Qt-based Multimedia player";
    longDescription = ''
      QMPlay2 is a video and audio player. It can play all formats supported by
      FFmpeg and libmodplug (including J2B and SFX). It also supports Audio CD,
      raw files, Rayman 2 music, and chiptunes. It also contains YouTube and
      MyFreeMP3 browser.
    '';
    license = lib.licenses.lgpl3Plus;
    mainProgram = "qmplay2";
    maintainers = with lib.maintainers; [
      kashw2
      ProxyVT
    ];
    platforms = lib.platforms.linux;
  };
})
```
