From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: Add Fish shell completions, generate others from source when possible
Date: Thu, 05 Feb 2026 17:36:13 +0000
Message-ID: <469996.rc2770344447@nixpkgs.nixlore.dev>
In-Reply-To: <469996.rc2612963947@nixpkgs.nixlore.dev>
References: <469996@nixpkgs.nixlore.dev> <469996.rc2612963947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469996#discussion_r2770344447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -74,11 +75,23 @@ rustPlatform.buildRustPackage.override
> [...]
> +            --fish <(CARGO_COMPLETE=fish cargo) \
> +            --zsh <(CARGO_COMPLETE=zsh cargo)
> +        ''
> +      else
> +        ''
> +          installShellCompletion --name cargo \
> +            --bash src/tools/cargo/src/etc/cargo.bashcomp.sh \
> +            --fish ${pkgsBuildBuild.cargo}/share/fish/vendor_completions.d/*.fish \

Can the maintainers/codeowners please answer this question? Thanks!
