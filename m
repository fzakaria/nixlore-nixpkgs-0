From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-bridge: 0-unstable-2025-06-28 -> 0-unstable-2025-09-30
Date: Wed, 01 Oct 2025 05:25:30 +0000
Message-ID: <447614.rc2393487949@nixpkgs.nixlore.dev>
In-Reply-To: <447614.patch.066aef7e82dd@nixpkgs.nixlore.dev>
References: <447614@nixpkgs.nixlore.dev> <447614.patch.066aef7e82dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447614#discussion_r2393487949
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -47,6 +48,13 @@ melpaBuild {
> [...]
>      })
> +
> +    # Revert using quelpa repo to get check inputs
> +    (fetchpatch2 {
> +      url = "https://github.com/manateelazycat/lsp-bridge/commit/a999c8432817a806ed9ad74b5e918ab9612bd09b.patch";
> +      revert = true;
> +      hash = "sha256-NK6hooWn78Hk26tcQbIwUiiJuQ/hhlbLK+pgiZT//fI=";
> +    })

I think `fetchpatch` is better here since `fetchpatch2` by default is not reproducible.  See https://github.com/NixOS/nixpkgs/pull/406131#issuecomment-3288561990
