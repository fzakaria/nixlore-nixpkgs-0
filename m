From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.modules: Add hint when using `config` in `imports`
Date: Mon, 04 Aug 2025 08:08:50 +0000
Message-ID: <430204.rc2250739401@nixpkgs.nixlore.dev>
In-Reply-To: <430204.rc2249852652@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev> <430204.rc2249852652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204#discussion_r2250739401
X-GitHub-Login: roberth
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

Thanks! I was thinking more or less [weak head normal form](https://nix.dev/manual/nix/2.30/language/evaluation.html?search=#values) but I didn't say it, and that wouldn't be the whole story either.
This would need a few paragraphs of docs to explain properly, and a link in the error message.
