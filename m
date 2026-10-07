From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Wed, 07 Oct 2026 07:47:53 +0000
Message-ID: <566925.rc4204366641@nixpkgs.nixlore.dev>
In-Reply-To: <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4204366641
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -120,23 +205,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            resourcesDir = "codex-resources";
> +          }
> +        )
> +      } \
> +      $out/codex-package.json
> +
> +    install -d $out/codex-path
> +    ln -s ${lib.getExe ripgrep} $out/codex-path/rg

Also here, does codex expect `rg` to be in this relative directory? Same for bubblewrap, can't that just be in `PATH`?
