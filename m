From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 18:29:38 +0000
Message-ID: <459868.rc2508239703@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2507597113@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2507597113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2508239703
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "--chdir"
> +    "${placeholder "out"}/lib/baballonia"
> +  ];
> +
> +  postUnpack = ''
> +    cp ${internal} $sourceRoot/src/Baballonia.Desktop/_internal.zip
> +
> +    # For some reason submodule perms get messed up

I believe this is a left over of dealing with submodule as flake inputs in the original packaging, if nix by default has the files / dirs as `755` and `644` this can probably be removed.
