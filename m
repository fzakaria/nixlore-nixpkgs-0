From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 01 Jul 2026 15:35:17 +0000
Message-ID: <524195.rc3507226849@nixpkgs.nixlore.dev>
In-Reply-To: <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.patch.d8dbd33a5ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3507226849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +        PREFIX=$out bash ./install.sh
> +
> +        wrapProgram $out/bin/sbx \
> +          --prefix PATH : ${lib.makeBinPath [ e2fsprogs ]}
> +
> +        export HOME=$TMPDIR
> +        $out/bin/sbx completion bash > sbx.bash

Please gate this behind canExecute so that cross compilation still works.
