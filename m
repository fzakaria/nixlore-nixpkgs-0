From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 03 Oct 2026 01:34:58 +0000
Message-ID: <554503.c5964157840@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5964157840
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for stopping by and providing your input!

I'm not a .NET person, so I don't know what's ideal. I just followed [what was in the nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#packaging-a-dotnet-application).

Here's an updated non-AOT derivation & tree, as I realized there are bundled libs that aren't needed.
``` nix
{
  lib,
  fetchFromGitHub,
  buildDotnetModule,
  dotnetCorePackages,
  glfw3,
  libGL,
  openal,
  SDL2,
  zmusic,
  nix-update-script,
}:

buildDotnetModule (finalAttrs: {
  pname = "helion";
  version = "1.0.0.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "Helion-Engine";
    repo = "Helion";
    tag = finalAttrs.version;
    hash = "sha256-04RGAoqWwxvtijZIHYZz+V6wgJ0OKuKPLdAbJa+Ol+s=";
  };

  dotnet-sdk = dotnetCorePackages.sdk_10_0;

  projectFile = "Client/Client.csproj";
  nugetDeps = ./deps.json;

  executables = [ "Helion" ];

  runtimeDeps = [
    glfw3
    libGL
    openal
    SDL2
    zmusic
  ];

  doCheck = true;
  testProjectFile = "Tests/Tests.csproj";

  postInstall = ''
    rm $out/lib/helion/{libglfw.so,libopenal.so.1,libSDL2-2.0.so,libzmusic.so,*.pdb}

    install -Dm444 Assets/Misc/Helion.desktop -t $out/share/applications
    install -Dm444 Assets/Misc/helion.svg $out/share/icons/hicolor/scalable/apps/Helion.svg
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "^([0-9.]+)$"
    ];
  };

  meta = {
    description = "Modern, fast-paced Doom FPS engine";
    longDescription = ''
      Helion is a Doom source port written in C# with a focus on performance. It
      renders statically with a state management system to reconcile dynamic map
      changes instead of walking the BSP tree, which makes very large maps
      playable. It supports WADs targeting vanilla, Boom, MBF, MBF21, ID24 and
      (partially) UDMF, and requires an OpenGL 3.3 capable GPU.
    '';
    homepage = "https://github.com/Helion-Engine/Helion";
    changelog = "https://github.com/Helion-Engine/Helion/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryNativeCode # libHelionACS-native.so
    ];
    maintainers = with lib.maintainers; [ keenanweaver ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "Helion";
  };
})
```

```
   12B ├── bin
  2.7K │   └── Helion
   12B ├── lib
  1.1K │   └── helion
  1.7M │       ├── assets.pk3
  3.4M │       ├── Core.dll
  2.5M │       ├── GlmSharp.dll
  106K │       ├── Helion
   12K │       ├── Helion.deps.json
  246K │       ├── Helion.dll
  330B │       ├── Helion.runtimeconfig.json
   21K │       ├── HelionACS.dll
   31K │       ├── IniParser.dll
  340K │       ├── libHelionACS-native.so
  184K │       ├── NAudio.Core.dll
  838K │       ├── NLog.dll
   90K │       ├── OpenTK.Audio.OpenAL.dll
   46K │       ├── OpenTK.Compute.dll
  8.5K │       ├── OpenTK.Core.dll
  4.9M │       ├── OpenTK.Graphics.dll
  8.5K │       ├── OpenTK.Input.dll
  348K │       ├── OpenTK.Mathematics.dll
   14K │       ├── OpenTK.Windowing.Common.dll
   58K │       ├── OpenTK.Windowing.Desktop.dll
   50K │       ├── OpenTK.Windowing.GraphicsLibraryFramework.dll
  8.6K │       ├── README.md
  626K │       ├── SDLControllerWrapper.dll
  1.1M │       ├── SixLabors.Fonts.dll
  2.0M │       ├── SixLabors.ImageSharp.dll
  176K │       ├── SixLabors.ImageSharp.Drawing.dll
   22B │       ├── SoundFonts
  3.1M │       │   └── Default.sf2
   14K │       ├── TextCopyLite.dll
   20K │       ├── xBRZNet.dll
   81K │       ├── zdbspSharp.dll
   18K │       └── ZMusicWrapper.dll
   34B └── share
   28B     ├── applications
  240B     │   └── Helion.desktop
   14B     └── icons
   16B         └── hicolor
    8B             └── scalable
   20B                 └── apps
   11K                     └── Helion.svg
```

Here's the AOT version & tree:

``` nix
{
  lib,
  fetchFromGitHub,
  buildDotnetModule,
  dotnetCorePackages,
  alsa-lib,
  clang,
  glib,
  libdecor,
  libGL,
  libmpg123,
  libpulseaudio,
  libsndfile,
  libx11,
  libxcursor,
  libxext,
  libxi,
  libxinerama,
  libxkbcommon,
  libxrandr,
  libxrender,
  libxxf86vm,
  pipewire,
  udev,
  wayland,
  zlib,
  nix-update-script,
}:

buildDotnetModule (finalAttrs: {
  pname = "helion";
  version = "1.0.0.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "Helion-Engine";
    repo = "Helion";
    tag = finalAttrs.version;
    hash = "sha256-04RGAoqWwxvtijZIHYZz+V6wgJ0OKuKPLdAbJa+Ol+s=";
  };

  dotnet-sdk = dotnetCorePackages.sdk_10_0;

  projectFile = "Client/Client.csproj";
  nugetDeps = ./deps-aot.json;

  selfContainedBuild = true;
  dotnetFlags = [ "-p:AOT=true" ];
  dotnetInstallFlags = [
    "-p:Version=${finalAttrs.version}"
    "-p:InformationalVersion=${finalAttrs.version}"
  ];

  nativeBuildInputs = [ clang ];

  buildInputs = [
    alsa-lib
    glib
    libmpg123
    libsndfile
    zlib
  ];

  runtimeDeps = [
    alsa-lib
    libdecor
    libGL
    libpulseaudio
    libx11
    libxcursor
    libxext
    libxi
    libxinerama
    libxkbcommon
    libxrandr
    libxrender
    libxxf86vm
    pipewire
    udev
    wayland
  ];

  executables = [ "Helion" ];

  postInstall = ''
    install -Dm444 Assets/Misc/Helion.desktop -t $out/share/applications
    install -Dm444 Assets/Misc/helion.svg $out/share/icons/hicolor/scalable/apps/Helion.svg
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version-regex"
      "^([0-9.]+)$"
    ];
  };

  meta = {
    description = "Modern, fast-paced Doom FPS engine";
    longDescription = ''
      Helion is a Doom source port written in C# with a focus on performance. It
      renders statically with a state management system to reconcile dynamic map
      changes instead of walking the BSP tree, which makes very large maps
      playable. It supports WADs targeting vanilla, Boom, MBF, MBF21, ID24 and
      (partially) UDMF, and requires an OpenGL 3.3 capable GPU.
    '';
    homepage = "https://github.com/Helion-Engine/Helion";
    changelog = "https://github.com/Helion-Engine/Helion/releases/tag/${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryNativeCode
    ];
    maintainers = with lib.maintainers; [ keenanweaver ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "Helion";
  };
})
```

```
   12B ├── bin
  6.4K │   └── Helion
   12B ├── lib
   70B │   └── helion
  1.7M │       ├── assets.pk3
   37M │       ├── Helion
  8.6K │       ├── README.md
   22B │       └── SoundFonts
  3.1M │           └── Default.sf2
   34B └── share
   28B     ├── applications
  240B     │   └── Helion.desktop
   14B     └── icons
   16B         └── hicolor
    8B             └── scalable
   20B                 └── apps
   11K                     └── Helion.svg
```

Doesn't seem to be a common pattern in nixpkgs. Less than 20 packages enable the `selfContainedBuild` option, and the 'AOT' matches I see are explicitly disabling AOT. @corngood Do you have any opinions on this from a .NET/nixpkgs perspective?

I don't really care which we go with, I care for maintainability and the feature-set to work as expected. I'd rather not download a pre-built binary as that essentially goes against what nix is about. If someone is able to provide an even better derivation, that would be greatly appreciated.
