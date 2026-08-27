From: "nineluj" <nineluj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuvio-desktop: init at 0.1.39-alpha, nuvio-engine: init at 0.1.7
Date: Thu, 27 Aug 2026 20:15:35 +0000
Message-ID: <543092.c5444709194@nixpkgs.nixlore.dev>
In-Reply-To: <543092@nixpkgs.nixlore.dev>
References: <543092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543092#issuecomment-5444709194
X-GitHub-Login: nineluj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: deleted my previous comment that did not include some additional required dependencies.

Here is a nix derivation using the latest appImage, tested on wayland. `_JAVA_AWT_WM_NONREPARENTING` was needed to make the window behave properly with regards to the size of the elements on the inside.

```nix
{
  appimageTools,
  cairo,
  fetchurl,
  glib,
  gtk3,
  lib,
  libX11,
  libXcomposite,
  makeWrapper,
  mpv,
  stdenv,
  webkitgtk_4_1,
}: let
  pname = "nuvio";
  version = "0.1.21-alpha";

  src = fetchurl {
    url = "https://github.com/NuvioMedia/NuvioDesktop/releases/download/${version}/Nuvio-Linux-x86_64-${version}.AppImage";
    hash = "sha256-L/aqbeNuU4/Qdp0Uzcxi5Il5TxbO3BqZG0El2BTcavc=";
  };

  extracted = appimageTools.extractType2 {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;

    nativeBuildInputs = [makeWrapper];

    extraInstallCommands = ''
      install -Dm444 ${extracted}/Nuvio.png $out/share/icons/hicolor/256x256/apps/nuvio.png
      wrapProgram $out/bin/nuvio \
        --set _JAVA_AWT_WM_NONREPARENTING 1 \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
          cairo
          glib
          gtk3
          libX11
          libXcomposite
          mpv
          stdenv.cc.cc
          webkitgtk_4_1
        ]}
    '';

    meta = {
      description = "Nuvio media streaming desktop client";
      homepage = "https://github.com/NuvioMedia/NuvioDesktop";
      license = lib.licenses.gpl3Only;
      platforms = lib.platforms.linux;
      mainProgram = "nuvio";
    };
  }
```
