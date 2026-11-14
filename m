From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Sat, 14 Nov 2026 14:29:01 +0000
Message-ID: <586292.rc4573949813@nixpkgs.nixlore.dev>
In-Reply-To: <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev> <586292.patch.c95ef7173267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#discussion_r4573949813
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1144,10 +1144,9 @@ let
> [...]
>                else
>                  { };
> -            getSubModules = optOptions.type.getSubModules or null;
>              submodules =
> -              if getSubModules != null then
> -                map (setDefaultModuleLocation opt._file) getSubModules ++ res.options
> +              if optOptions.type.getSubModules or null != null then
> +                map (setDefaultModuleLocation opt._file) optOptions.type.getSubModules or null ++ res.options

```suggestion
                map (setDefaultModuleLocation opt._file) optOptions.type.getSubModules ++ res.options
```
doesn't hurt, but it's a duplicate "or null" that the guarding condition already gates.
