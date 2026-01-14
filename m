From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 19:41:26 +0000
Message-ID: <479368.c3751293447@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3751293447
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the hytale-launcher within a flake like this:

```nix
inputs.hytale-launcher-nixpkgs.url = "github:karol-broda/nixpkgs/hytale-launcher-init";
```

```nix
flake.overlays.hytale-launcher =
  final: _prev:
  let
    version = "2026.01.14-cabac20";
  in
  {
    hytale-launcher =
      (final.callPackage "${inputs.hytale-launcher-nixpkgs}/pkgs/by-name/hy/hytale-launcher/package.nix" (
        final.lib.recursiveUpdate
          {
            inherit (final)
              lib
              stdenv
              fetchzip
              buildFHSEnv
              makeWrapper
              makeDesktopItem
              writeScript
              gtk3
              nss
              libsecret
              libsoup_3
              gdk-pixbuf
              glib
              webkitgtk_4_1
              xdg-utils
              jdk25
              libGL
              xorg
              alsa-lib
              udev
              ;
          }
          {
            lib.maintainers.karol-broda =
              (import "${inputs.hytale-launcher-nixpkgs}/maintainers/maintainer-list.nix").karol-broda;
            fetchzip =
              attrs:
              final.fetchzip (
                attrs
                // {
                  url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-${version}.zip";
                  hash = "sha256-14Klg+B4qUTTBWfOShvmKrv8TIrjZqhX84n1A6khSPM=";
                }
              );
          }
      )).overrideAttrs
        {
          inherit version;
        };
  };
```

This is how I am able to override the `src` of the `unwrapped` package.

Would it make sense to give access to the `hytale-launcher-unwrapped` package and also the possibility to override `unwrapped` from the wrapped package `hytale-launcher`?
Or will this be a non-issue once this is merged?
