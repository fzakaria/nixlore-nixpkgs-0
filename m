From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: support per-plugin lua config
Date: Fri, 10 Apr 2026 19:01:06 +0000
Message-ID: <507984.rc3066223027@nixpkgs.nixlore.dev>
In-Reply-To: <507984.rc3066123282@nixpkgs.nixlore.dev>
References: <507984@nixpkgs.nixlore.dev> <507984.rc3066123282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507984#discussion_r3066223027
X-GitHub-Login: teto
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

do you confound with the Home-manager PR by chance ? plugin `config` currently assumes "viml' , if we change the default to `lua` it would be a massive breaking change. I hope we can do it but it has to be gradual.
