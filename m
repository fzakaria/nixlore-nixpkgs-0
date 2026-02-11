From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: Fix Krokiet GUI startup on Wayland
Date: Wed, 11 Feb 2026 10:41:06 +0000
Message-ID: <487201.rc2792565637@nixpkgs.nixlore.dev>
In-Reply-To: <487201.patch.f07a29c5abaf@nixpkgs.nixlore.dev>
References: <487201@nixpkgs.nixlore.dev> <487201.patch.f07a29c5abaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487201#discussion_r2792565637
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -67,6 +75,19 @@ let
>        install -Dm444 -t $out/share/metainfo data/com.github.qarmin.czkawka.metainfo.xml
>      '';

```suggestion
    dontWrapGApps = true;

    postFixup = ''
      wrapGApp $out/bin/czkawka_gui

      patchelf --add-rpath "${
        lib.makeLibraryPath [
          fontconfig
          libglvnd
          libxkbcommon
          wayland
        ]
      }" $out/bin/krokiet
    '';
```
