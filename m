From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Wed, 18 Nov 2026 18:09:18 +0000
Message-ID: <521460.c6987264288@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#issuecomment-6987264288
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to build and run fine, but I did not test actual streaming functionality.
> 
> ```diff
> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> index 80bc3f8427b7..e4fba60f94cd 100644
> --- a/pkgs/by-name/gr/greenlight-stream/package.nix
> +++ b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -1,47 +1,28 @@
>  {
>    lib,
>    stdenv,
> -  fetchurl,
>    fetchFromGitHub,
>    fetchYarnDeps,
>    yarnConfigHook,
> -  yarnBuildHook,
> -  yarnInstallHook,
>    nodejs,
> -  nspr,
> -  nss,
> -  mesa,
> -  libglvnd,
> -  alsa-lib,
> -  libpulseaudio,
> -  flac,
> -  libxslt,
>    yq,
> -  atk,
> -  at-spi2-atk,
> -  at-spi2-core,
> -  cairo,
> -  cups,
> -  gtk3,
> -  pango,
> -  libjpeg_original,
> -  libxkbcommon,
> -  unzip,
>    electron_43,
>    makeWrapper,
>    makeDesktopItem,
>    copyDesktopItems,
> -  autoPatchelfHook,
>    nix-update-script,
>  }:
> +let
> +  electron = electron_43;
> +in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "greenlight-stream";
> -  version = "baa4072";
> +  version = "2.4.2-unstable-2026-11-16";
> 
>    src = fetchFromGitHub {
>      owner = "unknownskl";
>      repo = "greenlight";
> -    rev = "${finalAttrs.version}";
> +    rev = "baa4072cbe1583e76b6271a82e8eda7d46fcf9b9";
>      hash = "sha256-AkBO5Rw2ZflUJdrgya+OU4nm2s+Vo6FtMmbqy7E3oK0=";
>    };
> 
> @@ -57,43 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
> 
>    nativeBuildInputs = [
>      yarnConfigHook
> -    yarnBuildHook
> -    yarnInstallHook
>      nodejs
>      yq
> -    unzip
>      makeWrapper
> -    autoPatchelfHook
>      copyDesktopItems
>    ];
> 
> -  buildInputs = [
> -    nspr
> -    nss
> -    mesa
> -    libglvnd
> -    alsa-lib
> -    libpulseaudio
> -    flac
> -    libxslt
> -    stdenv.cc.cc.lib
> -    atk
> -    at-spi2-atk
> -    at-spi2-core
> -    cairo
> -    cups
> -    gtk3
> -    pango
> -    libjpeg_original
> -    libxkbcommon
> -  ];
> -
>    postPatch = ''
> -    cp -r ${electron_43.dist} electron-dist
> -    chmod -R u+w electron-dist
> -    yq -i -y ".electronDist = \"$PWD/electron-dist\" |
> -         del(.linux.target) |
> -         .linux.target = [\"dir\"]" $PWD/packages/desktop/electron-builder.yml
> +    yq -i -y ".electronDist = \"${electron.dist}\" |
> +      .electronVersion = \"${electron.version}\" |
> +      .linux.target = [\"dir\"]" packages/desktop/electron-builder.yml
>    '';
> 
>    buildPhase = ''
> @@ -107,35 +61,25 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
> 
> -    mkdir -p $out/lib/greenlight-stream $out/bin
> -
> -    cp -r packages/desktop/dist/linux-unpacked/* $out/lib/greenlight-stream/
> +    install -Dm644 packages/desktop/dist/linux-unpacked/resources/app.asar \
> +      $out/share/greenlight-stream/app.asar
> +    install -Dm644 packages/desktop/flatpak/io.github.unknownskl.greenlight.png \
> +      $out/share/icons/hicolor/512x512/apps/greenlight-stream.png
> 
> -    makeWrapper $out/lib/greenlight-stream/greenlight-desktop $out/bin/greenlight-stream \
> -      --add-flags "--no-sandbox" \
> -      --prefix LD_LIBRARY_PATH : "${
> -        lib.makeLibraryPath [
> -          mesa
> -          libglvnd
> -        ]
> -      }" \
> +    makeWrapper ${lib.getExe electron} $out/bin/greenlight-stream \
> +      --add-flags $out/share/greenlight-stream/app.asar \
>        --inherit-argv0
> 
>      runHook postInstall
>    '';
> 
> -  postInstall = ''
> -    install -Dm644 packages/desktop/flatpak/io.github.unknownskl.greenlight.png \
> -      $out/share/icons/hicolor/512x512/apps/greenlight-stream.png
> -  '';
> -
>    desktopItems = [
>      (makeDesktopItem {
>        name = "greenlight-stream";
>        exec = "greenlight-stream %U";
>        icon = "greenlight-stream";
>        desktopName = "Greenlight";
> -      genericName = "Desktop client for Greenlight-Desktop";
> +      genericName = "Xbox Cloud Gaming Client";
>        comment = finalAttrs.meta.description;
>        categories = [
>          "Game"
> @@ -145,10 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
> 
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> 
>    meta = {
> -    description = "Open-source client for xCloud and Xbox home streaming made in Typescript";
> +    description = "Client for xCloud and Xbox home streaming";
>      homepage = "https://github.com/unknownskl/greenlight";
>      downloadPage = "https://github.com/unknownskl/greenlight/releases";
>      license = lib.licenses.mit;
> ```

All these changes have been implemented and the program built and ran properly. Streaming also functioned as expected :+1:
