From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Wed, 07 Oct 2026 18:23:49 +0000
Message-ID: <566366.rc4210456807@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4209119726@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4209119726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4210456807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (lib.makeBinPath [
> +      ansilove
> +      fastfetch
> +    ])
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 durdraw.ini -t $out/share/durdraw

Usually when `$out/share` is used, it works either because the app was explicitly patched to use it, or because it uses relative paths w.r.t. its position in `$out/bin`.

In this case it seems it either checks in `~/.config` or in CWD:

https://github.com/durdraw/durdraw/blob/bacad9c4c3254ca9ffc95122b899e1d3293b063c/durdraw/durdraw_appstate.py#L304-L318

You can still of course copy this example config file in the output, but perhaps name it `$out/share/durdraw/durdraw.ini.example` or something
