From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-bridge: 0-unstable-2025-06-28 -> 0-unstable-2025-09-30
Date: Mon, 06 Oct 2025 14:25:16 +0000
Message-ID: <447614.rc2406645171@nixpkgs.nixlore.dev>
In-Reply-To: <447614.rc2393487949@nixpkgs.nixlore.dev>
References: <447614@nixpkgs.nixlore.dev> <447614.rc2393487949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447614#discussion_r2406645171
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

I have another look and find that the hash remains the same in this case because `revert = true`.  When `revert = true`, `fetchpatch2` does not include `index 8212f7a83d..8a1ccdb7e4 100644`.

See https://github.com/NixOS/nixpkgs/blob/f85c290b4730544c25c4a69d808b711bdd1dba0d/pkgs/build-support/fetchpatch/default.nix#L103-L106
