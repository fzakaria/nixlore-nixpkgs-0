From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Fri, 06 Feb 2026 17:25:23 +0000
Message-ID: <487610.r3764322783@nixpkgs.nixlore.dev>
In-Reply-To: <487610@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#pullrequestreview-3764322783
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking better! No longer getting the error, as well. Couple of minor things now.

- Please squash the update commit into the init commit and update it to the new version
- To ensure the icon works, you have to put it in the closure.
- Please change the PR title to match the new version

Here's what I think should be changed. Added the icon and made a small stylistic change:
``` nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  makeWrapper,
  msbuild,
  mono,
  libGL,
  libpng,
  libx11,
  gtk2-x11,
  makeDesktopItem,
  copyDesktopItems,
  unstableGitUpdater,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ultimate-doom-builder";
  version = "0-unstable-2026-02-01";

  src = fetchFromGitHub {
    owner = "jewalky";
    repo = "UltimateDoomBuilder";
    rev = "9d7a12b1164dc53964b594395f9d5d825a43ac12";
    hash = "sha256-FwGfrvF+UrmEw1lvcU4qL9OOP0n/ZmQTsIjQIxRvkmg=";
  };

  nativeBuildInputs = [
    msbuild
    makeWrapper
    copyDesktopItems
  ];

  buildInputs = [
    libGL
    libpng
    libx11
    gtk2-x11
  ];

  postPatch = ''
    # Replace git-based version generation with static values since we don't have .git directory
    # The GenerateGitVersion target normally runs git commands to get commit count and hash
    # We need to patch all *Mono.csproj files that have this target
    for file in Source/Core/BuilderMono.csproj Source/Plugins/BuilderModes/BuilderModesMono.csproj; do
      sed -i 's|<Exec Command="git rev-list --count HEAD"[^>]*>|<!-- Git replaced by Nix -->|g' "$file"
      sed -i 's|<Output TaskParameter="ConsoleOutput" PropertyName="GitCommitCount" />||g' "$file"
      sed -i 's|<Exec Command="git rev-parse --short=7 HEAD"[^>]*>|<!-- Git replaced by Nix -->|g' "$file"
      sed -i 's|<Output TaskParameter="ConsoleOutput" PropertyName="GitCommitHash" />||g' "$file"
      sed -i 's|</Exec>||g' "$file"

      # Set static version values
      sed -i 's|<GitCommitCount Condition=.*>0</GitCommitCount>|<GitCommitCount>4291</GitCommitCount>|g' "$file"
      sed -i 's|<GitCommitHash Condition=.*>0</GitCommitHash>|<GitCommitHash>9d7a12b</GitCommitHash>|g' "$file"
    done
  '';

  buildPhase = ''
    runHook preBuild

    # Won't compile without windows codepage identifier for UTF-8

    msbuild /nologo /verbosity:minimal -p:Configuration=Release /p:codepage=65001 ./BuilderMono.sln
    cp builder.sh Build/builder
    chmod +x Build/builder
    g++ -std=c++14 -O2 --shared -g3 -o Build/libBuilderNative.so -fPIC -I Source/Native Source/Native/*.cpp Source/Native/OpenGL/*.cpp Source/Native/OpenGL/gl_load/*.c -lX11 -ldl
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,opt,share/icons/hicolor/64x64/apps}

    cp -r Build $out/opt/UltimateDoomBuilder

    substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail mono ${mono}/bin/mono
    substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail Builder.exe $out/opt/UltimateDoomBuilder/Builder.exe

    wrapProgram $out/opt/UltimateDoomBuilder/builder \
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          gtk2-x11
          libGL
          libpng
          libx11
        ]
      }"

    ln -s $out/opt/UltimateDoomBuilder/builder $out/bin/ultimate-doom-builder

    cp $src/flatpak/icons/64x64/io.github.ultimatedoombuilder.ultimatedoombuilder.png $out/share/icons/hicolor/64x64/apps/ultimate-doom-builder.png

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "ultimate-doom-builder";
      exec = "ultimate-doom-builder";
      icon = "ultimate-doom-builder";
      desktopName = "Ultimate Doom Builder";
      comment = finalAttrs.meta.description;
      categories = [ "Development" ];
    })
  ];

  passthru.updateScript = unstableGitUpdater { };

  meta = {
    homepage = "https://github.com/jewalky/UltimateDoomBuilder";
    description = "Advanced Doom map editor based on Doom Builder 2 with Mono support";
    mainProgram = "ultimate-doom-builder";
    longDescription = ''
      Ultimate Doom Builder is a map editor for Doom, Heretic, Hexen, and Strife.
      It is a continuation of Doom Builder 2 with many new features and improvements,
      including cross-platform support via Mono.
    '';
    license = lib.licenses.gpl3Plus;
    # x86-only due to SSE intrinsics (xmmintrin.h)
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ sophronesis ];
  };
})
```
