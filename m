From: "Seudonym" <Seudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 09:58:23 +0000
Message-ID: <529449.rc3394955524@nixpkgs.nixlore.dev>
In-Reply-To: <529449.rc3394619561@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.rc3394619561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3394955524
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
> [...]
> +          (map (
> +            subOption:
> +            let
> +              # /rest/config/defaults/ignores only supports PUT
> +              method = if subOption == "ignores" then "PUT" else "PATCH";
> +              # /rest/config/defaults/ignores expects the list to be wrapped in an object with a "lines" attribute
> +              data =
> +                if subOption == "ignores" && builtins.isList cleanedConfig.defaults.ignores then

okay changed to pass the defaults sub option directly
