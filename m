From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 26 Jun 2026 14:26:23 +0000
Message-ID: <532071.rc3482015293@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3482015293
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -121,18 +150,61 @@ in
> [...]
>          "${pkgs.coreutils}/bin/mkdir" -p /var/lib/homebox/tmp
>        '';
> +      script = ''
> +        CREDENTIALS_DIRECTORY=''${CREDENTIALS_DIRECTORY?"Systemd specifies this value"}
> +
> +        ${lib.strings.concatLines (
> +          lib.attrsets.mapAttrsToList (
> +            n: _: "export ${n}=$(<\"$CREDENTIALS_DIRECTORY\"/${n})"

I think this results in _FILE values taking precedence, which I think is fine, but should probably be stated somewhere.
