From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sat, 14 Nov 2026 14:26:13 +0000
Message-ID: <586292.rc4573935406@nixpkgs.nixlore.dev>
In-Reply-To: <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev> <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#discussion_r4573935406
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -539,28 +539,38 @@ let
> [...]
> +                  {
> +                    file = module._file;
> +                    disabled = module.disabledModules;
> +                  }
> +                ];
> +              }
> +            else
> +              {

... to here

```suggestion
              let
                collectedImports = collectStructuredModules module._file module.key module.imports;
              in
              {
```
