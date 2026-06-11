From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 09:03:42 +0000
Message-ID: <529449.rc3394619561@nixpkgs.nixlore.dev>
In-Reply-To: <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3394619561
X-GitHub-Login: doronbehar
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

You should raise an error in case the `defaults.ignores` attribute is not a list. Or use the module system to force that. Don't silently ignore that setting if it is not of the correct type. I personally prefer the usage of the module system.

Also, if the module's `options` don't list `defaults.ignores` explicitly, why do you assume it is the list of lines, and not an attribute set just like you wrote below. If you'd assume the user has used the `{ lines = ... }` attribute set value for this option, you'd be able to avoid this `if subOption`.

I also believe that upstream decided to expect the `ignores` value to be a JSON object with `lines` key etc, and not a plain list, so that it might use that namespace differently in the future.
