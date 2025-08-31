From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 16:54:38 +0000
Message-ID: <434028.rc2312547785@nixpkgs.nixlore.dev>
In-Reply-To: <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2312547785
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/clippy-wrapper.nix b/pkgs/development/compilers/rust/clippy-wrapper.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ''
> +    mkdir -p $out/bin
> +    makeWrapper ${clippy-unwrapped}/bin/cargo-clippy $out/bin/cargo-clippy \
> +      --set CLIPPY_DRIVER $out/bin/clippy-driver \
> +      --prefix PATH : ${lib.makeBinPath [ rustc ]}
> +
> +    makeWrapper ${clippy-unwrapped}/bin/clippy-driver $out/bin/clippy-driver \
> +      --set SYSROOT ${sysroot}

Probably should be `--set-default`?
