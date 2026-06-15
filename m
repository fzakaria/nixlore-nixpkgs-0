From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Mon, 15 Jun 2026 22:46:42 +0000
Message-ID: <532108.c4713085732@nixpkgs.nixlore.dev>
In-Reply-To: <532108@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#issuecomment-4713085732
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @crop2000

I think is better to do something like this :
```
{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  pkg-config,
  alsa-lib,
  expat,
  freetype,
  fontconfig,
  libx11,
  libxcursor,
  libxext,
  libxinerama,
  libxrandr,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "kr106";
  version = "2.5.13";

  src = fetchFromGitHub {
    owner = "kayrockscreenprinting";
    repo = "ultramaster_kr106";
    tag = "v${finalAttrs.version}";
    hash = "sha256-R0nvtdhhrT+ucpBSsWjJEUCInd4/0jDammlUsaCgL6M=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    alsa-lib
    expat
    freetype
    fontconfig
    libx11
    libxcursor
    libxext
    libxinerama
    libxrandr
  ];

  cmakeFlags = [
    (lib.cmakeBool "KR106_COPY_AFTER_BUILD" false)
  ];

  # JUCE dlopen's these at runtime, crashes without them
  env.NIX_LDFLAGS = toString [
    "-lX11"
    "-lXext"
    "-lXcursor"
    "-lXinerama"
    "-lXrandr"
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib
    cp -r KR106_artefacts/Release/LV2  $out/lib/lv2
    cp -r KR106_artefacts/Release/VST3 $out/lib/vst3
    cp -r KR106_artefacts/Release/CLAP $out/lib/clap
    install -Dm755 "KR106_artefacts/Release/Standalone/Ultramaster KR-106" $out/bin/kr106

    runHook postInstall
  '';

  __structuredAttrs = true;
  strictDeps = true;

  doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Synthesizer plugin emulating the Roland Juno-6, Juno-60 and Juno-106";
    homepage = "https://kayrock.org/kr106";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ crop ];
    platforms = lib.platforms.linux;
    mainProgram = "kr106";
  };
})
```
Build OK
Test OK

https://github.com/user-attachments/assets/5811c9c1-63f6-42c7-8050-f9b14a717014

Best Regards

PS : What do you about that @GaetanLepage ?
If you have time to to look on it.
