From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.*: ensure `passthru.vimPlugin = true`
Date: Sun, 07 Jun 2026 08:07:23 +0000
Message-ID: <528883.rc3368987119@nixpkgs.nixlore.dev>
In-Reply-To: <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
References: <528883@nixpkgs.nixlore.dev> <528883.patch.3cf8ae56a23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528883#discussion_r3368987119
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
> @@ -28,4 +24,32 @@ lib.recurseIntoAttrs {
> [...]
> +          # exclude non-plugins
> +          lib.isDerivation elem
> +          && name != "corePlugins"
> +          # only plugins that don't have `vimPlugin = true`
> +          && elem.passthru.vimPlugin or false != true
> +        ) vimPluginsNoAliases
> +      ) == [ ];
> +    { };

Isn't it supposed to be a derivation?

```suggestion
    # testing is done during evaluation
    vim-full;
```
