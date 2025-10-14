From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add 'index' to module.args of listOf submodule
Date: Tue, 14 Oct 2025 20:34:04 +0000
Message-ID: <445774.rc2430386641@nixpkgs.nixlore.dev>
In-Reply-To: <445774.patch.df9aeab30a03@nixpkgs.nixlore.dev>
References: <445774@nixpkgs.nixlore.dev> <445774.patch.df9aeab30a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445774#discussion_r2430386641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -719,27 +719,55 @@ let
> [...]
> +                                value = def';
> +                              }
> +                            ]
> +                            ++ lib.optionals (elemType.name or null == "submodule") [
> +                              {
> +                                file = "<internal>";
> +                                value = {
> +                                  _module.args.index = acc.total + m - 1;

with `imap0`

```suggestion
                                  _module.args.index = acc.total + m;
```
