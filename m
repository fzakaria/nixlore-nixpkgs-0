From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 04:21:45 +0000
Message-ID: <544060.rc3654381916@nixpkgs.nixlore.dev>
In-Reply-To: <544060.patch.73991120004c@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.patch.73991120004c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3654381916
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minimega/default.nix b/pkgs/development/python-modules/minimega/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    # Generate minimega bindings from custom program
> +    pyapigen -out lib/minimega.py minimega
> +    cp README.md lib/
> +    cp VERSION lib/
> +    cd lib

You probably don't want to be changing directories mid-phase. You probably want to set `sourceRoot`. See https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md.

`sourceRoot = "${src.name}/lib"; `
