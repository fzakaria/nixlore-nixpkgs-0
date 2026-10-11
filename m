From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Sun, 11 Oct 2026 00:09:55 +0000
Message-ID: <431117.rc4239675321@nixpkgs.nixlore.dev>
In-Reply-To: <431117.patch.840d0b1fb353@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev> <431117.patch.840d0b1fb353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#discussion_r4239675321
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
> @@ -48,6 +58,8 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      sed -i \
>        -e '2i PATH="${pathAdd}:$PATH"' \
> +      -e '2i : "''${WINESERVER_BIN:=/run/current-system/sw/bin/wineserver}"' \

The package now uses wrapProgram, and I think you should make use of it - the wrapper has --set options to specify variables.

I also think that we should not assume system level installation of wine - instead, pull target binaries from `${wine}` package contents.
