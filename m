From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winetricks: apply patch to make WINE_BIN and WINESERVER_BIN overridable
Date: Fri, 16 Oct 2026 22:43:17 +0000
Message-ID: <431117.rc4299996154@nixpkgs.nixlore.dev>
In-Reply-To: <431117.rc4239675321@nixpkgs.nixlore.dev>
References: <431117@nixpkgs.nixlore.dev> <431117.rc4239675321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431117#discussion_r4299996154
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
> @@ -48,6 +58,8 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      sed -i \
>        -e '2i PATH="${pathAdd}:$PATH"' \
> +      -e '2i : "''${WINESERVER_BIN:=/run/current-system/sw/bin/wineserver}"' \

> I also think that we should not assume system level installation of wine - instead, pull target binaries from `${wine}` package contents.

Not sure that's a good idea with all the different wine variants we have. Ideally we could continue to go by `PATH`. https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-6084406702 / #572765 could accomplish that assuming it doesn't break anything.
