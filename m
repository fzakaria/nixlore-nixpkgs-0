From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: support per-plugin lua config
Date: Fri, 10 Apr 2026 19:07:30 +0000
Message-ID: <507984.rc3066249212@nixpkgs.nixlore.dev>
In-Reply-To: <507984.rc3066123282@nixpkgs.nixlore.dev>
References: <507984@nixpkgs.nixlore.dev> <507984.rc3066123282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507984#discussion_r3066249212
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
> @@ -26,6 +27,15 @@ let
> [...]
>  
> +        type = lib.mkOption {
> +          type = lib.types.either (lib.types.enum [
> +            "lua"
> +            "viml"
> +          ]) lib.types.str;
> +          description = "Language used in config. Configurations are aggregated per-language.";
> +          default = "viml";

yes, sorry. jumping between so many prs/issues today...
