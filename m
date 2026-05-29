From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nocturne: 1.1.1 -> 1.2.1
Date: Fri, 29 May 2026 12:54:26 +0000
Message-ID: <525332.rc3324440193@nixpkgs.nixlore.dev>
In-Reply-To: <525332.rc3321390606@nixpkgs.nixlore.dev>
References: <525332@nixpkgs.nixlore.dev> <525332.rc3321390606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525332#discussion_r3324440193
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -2,94 +2,110 @@
> [...]
>      python3Packages.syncedlyrics
> -    python3Packages.pycairo
>      python3Packages.colorthief
> -    python3Packages.favicon
> -    python3Packages.mpris-server
> -    python3Packages.pillow
> +    mpris-server
>    ];

- `favicon` was not being used:
`grep -r "favicon" result/share/nocturne/nocturne/` no instance where it was imported

- `pycairo`
`grep -r "import cairo" result/share/nocturne/nocturne/ --include="*.py" -l` same thing empty list

- `mpris-server` yeah that was a mistake, i didn't know they added it back, so i packaged the mpris_server fork from `jeffser`

- `pillow` was just moved, i didn't remove it at all
