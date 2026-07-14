From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskreen: 2.0.4 -> 3.2.1
Date: Tue, 14 Jul 2026 07:26:47 +0000
Message-ID: <472261.c4966460059@nixpkgs.nixlore.dev>
In-Reply-To: <472261@nixpkgs.nixlore.dev>
References: <472261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472261#issuecomment-4966460059
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this PR be merged?
Half a year has passed, and newer versions have been released. This package also appears to be missing a desktop entry.
Taking inspiration from other nix packages that use AppImage, I created the following derivation that is simpler and includes a desktop entry. I have verified it works locally. (I don't have a Linux ARM64 device, so I was unable to verify it.)

```nix
    {
      lib,
      stdenvNoCC,
      fetchurl,
      appimageTools,
    }:
    appimageTools.wrapType2 rec {
      pname = "deskreen";
      version = "3.2.16";

      src =
        let
          sources = {
            x86_64-linux = {
              arch = "x86_64";
              hash = "sha256-JcVKRINEWHJXzpdyiMSzx+cp/BzHBhrXRxYizQmkerI=";
            };
          };
        in
        fetchurl {
          url = "https://github.com/pavlobu/deskreen/releases/download/v${version}/deskreen-ce-${version}-${
            sources.${stdenvNoCC.hostPlatform.system}.arch
          }.AppImage";
          inherit (sources.${stdenvNoCC.hostPlatform.system}) hash;
        };
      extraInstallCommands =
        let
          contents = appimageTools.extractType2 { inherit pname version src; };
        in
        ''
          install -m 444 -D ${contents}/deskreen-ce.desktop $out/share/applications/deskreen-ce.desktop
          install -m 444 -D ${contents}/usr/share/icons/hicolor/256x256/apps/deskreen-ce.png \
            $out/share/icons/hicolor/512x512/apps/deskreen-ce.png
          substituteInPlace $out/share/applications/deskreen-ce.desktop \
            --replace-fail 'Exec=AppRun' 'Exec=deskreen'
        '';

      meta = {
        description = "Turn any device into a secondary screen for your computer";
        homepage = "https://deskreen.com";
        license = lib.licenses.agpl3Only;
        mainProgram = "deskreen";
        maintainers = with lib.maintainers; [
          leo248
        ];
        platforms = [
          "x86_64-linux"
          "aarch64-linux"
        ];
      };
    }
```
