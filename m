From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whdd: init at 3.1
Date: Fri, 19 Sep 2025 17:34:44 +0000
Message-ID: <444288.rc2363859606@nixpkgs.nixlore.dev>
In-Reply-To: <444288.patch.46f3f602a58e@nixpkgs.nixlore.dev>
References: <444288@nixpkgs.nixlore.dev> <444288.patch.46f3f602a58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444288#discussion_r2363859606
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whdd/package.nix b/pkgs/by-name/wh/whdd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ncurses
> +  ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  enableParallelBuilding = true;
> +  strictDeps = true;
> +
> +  installFlags = [ "DESTDIR=${placeholder "out"}" ];

The program uses [`smartctl`](https://github.com/whdd/whdd/blob/f8dec1e07b30c67464b32f3ec690f6ad34af8726/libdevcheck/utils.c#L85) and some [GNU utils](https://github.com/whdd/whdd/blob/f8dec1e07b30c67464b32f3ec690f6ad34af8726/cui/main.c#L46) for a couple of its actions, so you need to provide them here
```suggestion
  installFlags = [ "DESTDIR=${placeholder "out"}" ];
  
  postInstall = ''
    wrapProgram $out/bin/whdd \
      --prefix PATH : ${lib.makeBinPath [smartmontools gnugrep gawk coreutils]}
  '';
```
for `smartctl`, `grep`, `awk` and `tr` respectively
