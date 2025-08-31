From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 17:16:47 +0000
Message-ID: <434028.rc2312554089@nixpkgs.nixlore.dev>
In-Reply-To: <434028.rc2312550368@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.rc2312550368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2312554089
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/clippy-wrapper.nix b/pkgs/development/compilers/rust/clippy-wrapper.nix
> @@ -0,0 +1,36 @@
> [...]
> +    };
> +  }
> +
> +  ''
> +    mkdir -p $out/bin
> +    makeWrapper ${clippy-unwrapped}/bin/cargo-clippy $out/bin/cargo-clippy \
> +      --set CLIPPY_DRIVER $out/bin/clippy-driver \
> +      --prefix PATH : ${lib.makeBinPath [ rustc ]}

actually now that you say it, i don't think it does.
just tested and it also works without it
