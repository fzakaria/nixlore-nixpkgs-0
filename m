From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.modules: Add hint when using `config` in `imports`
Date: Sun, 03 Aug 2025 09:17:00 +0000
Message-ID: <430204.rc2249852652@nixpkgs.nixlore.dev>
In-Reply-To: <430204.patch.5620fc678ed4@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev> <430204.patch.5620fc678ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204#discussion_r2249852652
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -254,11 +254,11 @@ let
> [...]
>                      lib
>                      options
> -                    config
>                      specialArgs
>                      ;
>                    _class = class;
>                    _prefix = prefix;
> +                  config = addErrorContext "if you get an infinite recursion here, you probably reference `config` in `imports`. This is not possible. If you are trying to achieve a conditional behavior dependent on `config`, consider importing unconditionally, and using `mkEnableOption` and `mkIf` to control its effect." config;

```suggestion
                  config = addErrorContext "if you get an infinite recursion here, you probably reference `config` in `imports`. If you are trying to achieve a conditional import behavior dependent on `config`, consider importing unconditionally, and using `mkEnableOption` and `mkIf` to control its effect." config;
```

Using config in imports is possible in general. But its not possible to do conditional imports where the condition depends on config. Thats two different statements
